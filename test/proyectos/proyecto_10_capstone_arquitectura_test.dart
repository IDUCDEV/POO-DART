import 'dart:io';

import 'package:dart_poo_lab/proyectos/capstone_arquitectura.dart';
import 'package:test/test.dart';

void main() {
  final ahora = DateTime.utc(2026, 3, 1, 10);
  Dinero eur(int centavos) => Dinero(centavos, 'EUR');

  ComposicionGastos composicion({DateTime? momento, Almacen? almacen}) {
    final reloj = RelojFijo(momento ?? ahora);
    if (almacen == null) {
      return ComposicionGastos.enMemoria(reloj: reloj);
    }
    return ComposicionGastos.persistente(almacen: almacen, reloj: reloj);
  }

  SolicitudGasto gasto({
    String id = 'G-001',
    String empleadoId = 'e1',
    String concepto = 'Taxi al aeropuerto',
    Categoria categoria = Categoria.viaje,
    Dinero? importe,
    EstadoSolicitud estado = const Pendiente(),
    DateTime? creadaEn,
  }) =>
      SolicitudGasto(
        id: id,
        empleadoId: empleadoId,
        concepto: concepto,
        categoria: categoria,
        importe: importe ?? eur(12000),
        creadaEn: creadaEn ?? ahora,
        estado: estado,
      );

  group('Proyecto 10 - Capstone de arquitectura', () {
    group('dominio', () {
      test('rechaza solicitudes con datos inválidos', () {
        // Act & Assert
        expect(
          () => gasto(empleadoId: ' '),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => gasto(concepto: ''),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => gasto(importe: eur(0)),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => gasto(importe: eur(-1)),
          throwsA(isA<GastoException>()),
        );
      });

      test('la política aprueba hasta el umbral y deja pendiente el resto', () {
        // Arrange
        const politica = UmbralAprobacion(Dinero(10000, 'EUR'));

        // Act
        final pequena = politica.evaluar(importe: eur(10000), ahora: ahora);
        final grande = politica.evaluar(importe: eur(10001), ahora: ahora);

        // Assert
        expect(pequena, isA<Aprobada>());
        expect((pequena as Aprobada).fecha, equals(ahora));
        expect(pequena.aprobadaPor, equals('automática'));
        expect(grande, isA<Pendiente>());
      });

      test('el estado es exhaustivo en un switch sin default', () {
        // Arrange
        String describir(EstadoSolicitud estado) => switch (estado) {
              Pendiente() => 'pendiente',
              Aprobada() => 'aprobada',
              Rechazada() => 'rechazada',
            };

        // Act & Assert
        expect(describir(const Pendiente()), equals('pendiente'));
        expect(
          describir(Aprobada(fecha: ahora, aprobadaPor: 'Ana')),
          equals('aprobada'),
        );
        expect(
          describir(Rechazada(fecha: ahora, motivo: 'Duplicado')),
          equals('rechazada'),
        );
      });

      test('conEstado devuelve una copia sin mutar la original', () {
        // Arrange
        final original = gasto();
        final aprobada = original.conEstado(
          Aprobada(fecha: ahora, aprobadaPor: 'Ana'),
        );

        // Assert
        expect(original.estaPendiente, isTrue);
        expect(aprobada.estaAprobada, isTrue);
        expect(aprobada.id, equals(original.id));
        expect(aprobada.importe, equals(original.importe));
      });
    });

    group('aplicación', () {
      test('crear aprueba automáticamente los gastos pequeños', () {
        // Arrange
        final c = composicion();

        // Act
        final solicitud = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Comida con cliente',
          categoria: Categoria.comida,
          importe: eur(5000),
        );

        // Assert
        expect(solicitud.id, equals('G-001'));
        expect(solicitud.estaAprobada, isTrue);
        expect(solicitud.creadaEn, equals(ahora));
        expect(c.repositorio.buscar('G-001'), same(solicitud));
        expect(
          (c.notificador as NotificadorEnMemoria).mensajes.single.destino,
          equals('e1'),
        );
      });

      test('crear deja pendientes los gastos que superan el umbral', () {
        // Arrange
        final c = composicion();

        // Act
        final solicitud = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );

        // Assert
        expect(solicitud.estaPendiente, isTrue);
        expect(c.servicio.pendientes(), hasLength(1));
        expect(c.servicio.totalAprobado(), equals(eur(0)));
      });

      test('aprobar un pendiente registra fecha y aprobador', () {
        // Arrange
        final c = composicion();
        final solicitud = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );

        // Act
        final aprobada = c.servicio.aprobar(solicitud.id, aprobador: 'Ana');

        // Assert
        expect(aprobada.estaAprobada, isTrue);
        final estado = aprobada.estado as Aprobada;
        expect(estado.fecha, equals(ahora));
        expect(estado.aprobadaPor, equals('Ana'));
        expect(c.repositorio.buscar(solicitud.id)?.estaAprobada, isTrue);
        expect(c.servicio.pendientes(), isEmpty);
        expect(c.servicio.totalAprobado(), equals(eur(50000)));
      });

      test('rechazar un pendiente conserva el motivo', () {
        // Arrange
        final c = composicion();
        final solicitud = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );

        // Act
        final rechazada = c.servicio.rechazar(
          solicitud.id,
          motivo: 'Sin presupuesto',
        );

        // Assert
        expect(rechazada.estaRechazada, isTrue);
        expect(
            (rechazada.estado as Rechazada).motivo, equals('Sin presupuesto'));
        expect(c.servicio.pendientes(), isEmpty);
        expect(
          (c.notificador as NotificadorEnMemoria).mensajes.last.mensaje,
          contains('Sin presupuesto'),
        );
      });

      test('no se puede aprobar dos veces ni aprobar un rechazado', () {
        // Arrange
        final c = composicion();
        final primera = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );
        c.servicio.aprobar(primera.id, aprobador: 'Ana');
        final segunda = c.servicio.crear(
          empleadoId: 'e2',
          concepto: 'Hotel',
          categoria: Categoria.viaje,
          importe: eur(30000),
        );
        c.servicio.rechazar(segunda.id, motivo: 'Duplicado');

        // Act & Assert
        expect(
          () => c.servicio.aprobar(primera.id, aprobador: 'Ana'),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => c.servicio.aprobar(segunda.id, aprobador: 'Ana'),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => c.servicio.rechazar(primera.id, motivo: 'Tarde'),
          throwsA(isA<GastoException>()),
        );
      });

      test('valida aprobador, motivo y solicitud inexistente', () {
        // Arrange
        final c = composicion();

        // Act & Assert
        expect(
          () => c.servicio.aprobar('G-999', aprobador: 'Ana'),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => c.servicio.rechazar('G-999', motivo: 'Duplicado'),
          throwsA(isA<GastoException>()),
        );
        final solicitud = c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );
        expect(
          () => c.servicio.aprobar(solicitud.id, aprobador: ' '),
          throwsA(isA<GastoException>()),
        );
        expect(
          () => c.servicio.rechazar(solicitud.id, motivo: ' '),
          throwsA(isA<GastoException>()),
        );
      });

      test('totalAprobado suma solo las aprobadas', () {
        // Arrange
        final c = composicion();
        c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Comida',
          categoria: Categoria.comida,
          importe: eur(5000),
        );
        c.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Material',
          categoria: Categoria.material,
          importe: eur(2500),
        );
        final pendiente = c.servicio.crear(
          empleadoId: 'e2',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );
        c.servicio.rechazar(pendiente.id, motivo: 'Sin presupuesto');

        // Act & Assert
        expect(c.servicio.totalAprobado(), equals(eur(7500)));
        expect(c.servicio.deEmpleado('e1'), hasLength(2));
        expect(c.servicio.deEmpleado('e2'), hasLength(1));
      });

      test('los ids continúan a partir de los datos persistidos', () {
        // Arrange
        final almacen = AlmacenEnMemoria();
        final primero = composicion(almacen: almacen);
        primero.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Comida',
          categoria: Categoria.comida,
          importe: eur(5000),
        );

        // Act
        final segundo = composicion(almacen: almacen);
        final nueva = segundo.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Material',
          categoria: Categoria.material,
          importe: eur(2500),
        );

        // Assert
        expect(nueva.id, equals('G-002'));
      });
    });

    group('infraestructura', () {
      test('el repositorio JSON conserva importes y estados', () {
        // Arrange
        final almacen = AlmacenEnMemoria();
        final primero = composicion(almacen: almacen);
        final aprobada = primero.servicio.crear(
          empleadoId: 'e1',
          concepto: 'Comida',
          categoria: Categoria.comida,
          importe: eur(5000),
        );
        final pendiente = primero.servicio.crear(
          empleadoId: 'e2',
          concepto: 'Vuelo',
          categoria: Categoria.viaje,
          importe: eur(50000),
        );
        primero.servicio.rechazar(pendiente.id, motivo: 'Sin presupuesto');

        // Act
        final segundo = composicion(almacen: almacen);
        final recuperada = segundo.repositorio.buscar(aprobada.id);
        final rechazada = segundo.repositorio.buscar(pendiente.id);

        // Assert
        expect(segundo.repositorio.listar(), hasLength(2));
        expect(recuperada?.estaAprobada, isTrue);
        expect(recuperada?.importe, equals(eur(5000)));
        expect(rechazada?.estaRechazada, isTrue);
        expect(
            (rechazada?.estado as Rechazada).motivo, equals('Sin presupuesto'));
        expect(segundo.servicio.totalAprobado(), equals(eur(5000)));
      });

      test('un almacén corrupto falla con FormatException', () {
        // Act & Assert
        expect(
          () => RepositorioGastosJson(AlmacenEnMemoria('no es json')),
          throwsA(isA<FormatException>()),
        );
        expect(
          () => RepositorioGastosJson(AlmacenEnMemoria('{}')),
          throwsA(isA<FormatException>()),
        );
        expect(
          () => RepositorioGastosJson(AlmacenEnMemoria('[{"id":"G-1"}]')),
          throwsA(isA<FormatException>()),
        );
      });

      test('el mapeador JSON hace round-trip de los tres estados', () {
        // Arrange
        final solicitudes = <SolicitudGasto>[
          gasto(),
          gasto(
              id: 'G-002', estado: Aprobada(fecha: ahora, aprobadaPor: 'Ana')),
          gasto(id: 'G-003', estado: Rechazada(fecha: ahora, motivo: 'No')),
        ];

        // Act & Assert
        for (final solicitud in solicitudes) {
          final copia = SolicitudGastoJson.desdeJson(
            SolicitudGastoJson.aJson(solicitud),
          );
          expect(copia.id, equals(solicitud.id));
          expect(copia.importe, equals(solicitud.importe));
          expect(copia.estado.nombre, equals(solicitud.estado.nombre));
        }
      });

      test('AlmacenArchivo escribe y lee en disco', () {
        // Arrange
        final directorio = Directory.systemTemp.createTempSync('gastos_');
        addTearDown(() => directorio.deleteSync(recursive: true));
        final almacen = AlmacenArchivo('${directorio.path}/gastos.json');

        // Act
        expect(almacen.leer(), isNull);
        almacen.escribir('["ok"]');

        // Assert
        expect(almacen.leer(), equals('["ok"]'));
      });
    });

    group('fitness de arquitectura', () {
      test('el dominio no importa infraestructura ni E/S', () {
        final archivos =
            _archivosDart('lib/proyectos/capstone_arquitectura/domain');
        expect(archivos, isNotEmpty, reason: 'No se encontró el dominio');
        for (final archivo in archivos) {
          final codigo = archivo.readAsStringSync();
          expect(codigo, isNot(contains('dart:io')), reason: archivo.path);
          expect(codigo, isNot(contains('dart:convert')), reason: archivo.path);
          expect(codigo, isNot(contains('../application')),
              reason: archivo.path);
          expect(
            codigo,
            isNot(contains('../infrastructure')),
            reason: archivo.path,
          );
          expect(codigo, isNot(contains('DateTime.now()')),
              reason: archivo.path);
        }
      });

      test('la aplicación no importa infraestructura ni E/S', () {
        final archivos =
            _archivosDart('lib/proyectos/capstone_arquitectura/application');
        expect(archivos, isNotEmpty, reason: 'No se encontró la aplicación');
        for (final archivo in archivos) {
          final codigo = archivo.readAsStringSync();
          expect(codigo, isNot(contains('dart:io')), reason: archivo.path);
          expect(codigo, isNot(contains('dart:convert')), reason: archivo.path);
          expect(
            codigo,
            isNot(contains('../infrastructure')),
            reason: archivo.path,
          );
        }
      });

      test('la infraestructura implementa los puertos de aplicación', () {
        // Arrange
        final c = ComposicionGastos.enMemoria();

        // Act & Assert
        expect(c.repositorio, isA<RepositorioGastos>());
        expect(c.notificador, isA<Notificador>());
        expect(c.reloj, isA<Reloj>());
        expect(c.servicio, isA<ServicioGastos>());
      });
    });
  });
}

List<File> _archivosDart(String ruta) {
  final directorio = Directory(ruta);
  if (!directorio.existsSync()) {
    throw StateError('No existe el directorio: $ruta');
  }
  return directorio
      .listSync(recursive: true)
      .whereType<File>()
      .where((archivo) => archivo.path.endsWith('.dart'))
      .toList(growable: false);
}
