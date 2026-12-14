import 'package:dart_poo_lab/proyectos/tarifas.dart';
import 'package:test/test.dart';

void main() {
  Peso peso(int gramos) => switch (Peso.crear(gramos)) {
        Ok<Peso>(:final valor) => valor,
        Err<Peso>() => throw StateError('Peso inválido en el test'),
      };

  Direccion direccion({Zona zona = Zona.centro}) => switch (Direccion.crear(
        calle: 'Mayor 1',
        codigoPostal: '28001',
        zona: zona,
      )) {
        Ok<Direccion>(:final valor) => valor,
        Err<Direccion>() => throw StateError('Dirección inválida en el test'),
      };

  Envio envio({
    int gramos = 2000,
    Zona zona = Zona.centro,
    bool express = false,
    bool asegurado = false,
  }) =>
      Envio(
        destino: direccion(zona: zona),
        peso: peso(gramos),
        express: express,
        asegurado: asegurado,
      );

  group('Proyecto 08 - Motor de tarifas de envío', () {
    test('Result distingue Ok y Err y permite un valor por defecto', () {
      // Arrange
      const ok = Ok<int>(3);
      const err = Err<int>(Fallo('x', 'fallo'));

      // Act & Assert
      expect(ok.esOk, isTrue);
      expect(err.esOk, isFalse);
      expect(ok.fallo, isNull);
      expect(err.fallo.codigo, equals('x'));
      expect(err.getOrElse(7), equals(7));
      expect(ok.getOrElse(7), equals(3));
    });

    test('map transforma Ok y conserva Err', () {
      // Arrange
      const ok = Ok<int>(2);
      const err = Err<int>(Fallo('x', 'fallo'));

      // Act
      final doble = ok.map((valor) => valor * 2);
      final error = err.map((valor) => valor * 2);

      // Assert
      expect(doble, equals(const Ok<int>(4)));
      expect(error, isA<Err<int>>());
      expect((error as Err<int>).fallo.codigo, equals('x'));
    });

    test('flatMap encadena y corta en el primer error', () {
      // Arrange
      var llamadas = 0;
      Result<int> sumarUno(int valor) {
        llamadas++;
        return Ok<int>(valor + 1);
      }

      // Act
      final encadenado = const Ok<int>(1).flatMap(sumarUno).flatMap(sumarUno);
      final cortado = const Err<int>(Fallo('x', 'fallo'))
          .flatMap(sumarUno)
          .flatMap(sumarUno);

      // Assert
      expect(encadenado.getOrElse(0), equals(3));
      expect(cortado.esOk, isFalse);
      expect(llamadas, equals(2));
    });

    test('fold permite consumir ambos caminos', () {
      // Act
      final textoOk = const Ok<int>(2).fold(
        ok: (valor) => 'ok:$valor',
        err: (fallo) => 'err:${fallo.codigo}',
      );
      final textoErr = const Err<int>(Fallo('x', 'fallo')).fold(
        ok: (valor) => 'ok:$valor',
        err: (fallo) => 'err:${fallo.codigo}',
      );

      // Assert
      expect(textoOk, equals('ok:2'));
      expect(textoErr, equals('err:x'));
    });

    test('Peso valida rango y calcula kilos facturables', () {
      // Act & Assert
      expect(Peso.crear(0).fallo?.codigo, equals('peso_invalido'));
      expect(Peso.crear(-5).fallo?.codigo, equals('peso_invalido'));
      expect(Peso.crear(50001).fallo?.codigo, equals('peso_excesivo'));
      expect(peso(1500).kilosFacturables, equals(2));
      expect(peso(2000).kilosFacturables, equals(2));
      expect(peso(2001).kilosFacturables, equals(3));
    });

    test('Direccion valida calle y código postal', () {
      // Act & Assert
      expect(
        Direccion.crear(calle: ' ', codigoPostal: '28001', zona: Zona.centro)
            .fallo
            ?.codigo,
        equals('calle_vacia'),
      );
      expect(
        Direccion.crear(calle: 'Mayor', codigoPostal: '2800', zona: Zona.centro)
            .fallo
            ?.codigo,
        equals('cp_invalido'),
      );
      expect(
        Direccion.crear(
                calle: 'Mayor', codigoPostal: 'ABC12', zona: Zona.centro)
            .fallo
            ?.codigo,
        equals('cp_invalido'),
      );
      expect(direccion().calle, equals('Mayor 1'));
    });

    test('las especificaciones se combinan con y, o y no', () {
      // Arrange
      const ligero = PesoMaximo(2000);
      const nacional = ZonaPermitida(<Zona>{Zona.centro, Zona.norte});
      final express = envio(express: true);

      // Act & Assert
      expect(ligero.es(envio(gramos: 2000)), isTrue);
      expect(ligero.es(envio(gramos: 2001)), isFalse);
      expect(nacional.es(envio(zona: Zona.norte)), isTrue);
      expect(nacional.es(envio(zona: Zona.sur)), isFalse);
      expect(ligero.y(nacional).es(envio(zona: Zona.sur)), isFalse);
      expect(ligero.o(nacional).es(envio(zona: Zona.sur)), isTrue);
      expect(ligero.no().es(envio(gramos: 2001)), isTrue);
      expect(const EsExpress().es(express), isTrue);
      expect(
          Predicado<Envio>((e) => e.peso.gramos == 2000).es(envio()), isTrue);
    });

    test('la calculadora cobra base por zona y kilos facturables', () {
      // Arrange
      const calculadora = CalculadoraTarifa();

      // Act
      final centro = calculadora.calcular(envio());
      final norte = calculadora.calcular(envio(zona: Zona.norte));
      final dosKilos = calculadora.calcular(envio(gramos: 1500));

      // Assert
      expect(centro, equals(const Ok<Dinero>(Dinero(645, 'EUR'))));
      expect(norte, equals(const Ok<Dinero>(Dinero(745, 'EUR'))));
      expect(dosKilos, equals(const Ok<Dinero>(Dinero(645, 'EUR'))));
    });

    test('express suma el recargo fijo', () {
      // Arrange
      const calculadora = CalculadoraTarifa();

      // Act
      final total = calculadora.calcular(envio(express: true));

      // Assert
      expect(total, equals(const Ok<Dinero>(Dinero(995, 'EUR'))));
    });

    test('los decoradores enriquecen el precio en orden', () {
      // Arrange
      const calculadora = CalculadoraTarifa(
        decoradores: <DecoradorPrecio>[
          CombustibleDecorador(),
          SeguroDecorador(),
        ],
      );

      // Act
      final sinSeguro = calculadora.calcular(envio());
      final conSeguro = calculadora.calcular(envio(asegurado: true));

      // Assert
      expect(sinSeguro, equals(const Ok<Dinero>(Dinero(765, 'EUR'))));
      expect(conSeguro, equals(const Ok<Dinero>(Dinero(780, 'EUR'))));
    });

    test('una zona fuera de cobertura devuelve Err sin lanzar', () {
      // Arrange
      const calculadora = CalculadoraTarifa();

      // Act
      final resultado = calculadora.calcular(envio(zona: Zona.internacional));

      // Assert
      expect(resultado.fallo?.codigo, equals('fuera_cobertura'));
      expect(
        () => calculadora.calcular(envio(zona: Zona.internacional)),
        returnsNormally,
      );
    });

    test('cotizar devuelve Ok con la cotización completa', () {
      // Arrange
      const servicio = ServicioEnvios();

      // Act
      final resultado = servicio.cotizar(
        pesoGramos: 2000,
        calle: 'Mayor 1',
        codigoPostal: '28001',
        zona: Zona.centro,
        express: true,
      );

      // Assert
      expect(resultado.esOk, isTrue);
      final cotizacion = (resultado as Ok<Cotizacion>).valor;
      expect(cotizacion.precio, equals(const Dinero(995, 'EUR')));
      expect(cotizacion.express, isTrue);
      expect(cotizacion.destino.calle, equals('Mayor 1'));
    });

    test('cotizar propaga errores de peso y dirección', () {
      // Arrange
      const servicio = ServicioEnvios();

      // Act
      final pesoInvalido = servicio.cotizar(
        pesoGramos: 0,
        calle: 'Mayor 1',
        codigoPostal: '28001',
        zona: Zona.centro,
      );
      final direccionInvalida = servicio.cotizar(
        pesoGramos: 1000,
        calle: '',
        codigoPostal: '28001',
        zona: Zona.centro,
      );

      // Assert
      expect(pesoInvalido.fallo?.codigo, equals('peso_invalido'));
      expect(pesoInvalido.fallo?.campo, equals('peso'));
      expect(direccionInvalida.fallo?.codigo, equals('calle_vacia'));
      expect(direccionInvalida.fallo?.campo, equals('calle'));
    });

    test('cotizar con zona internacional propaga el fallo de cobertura', () {
      // Arrange
      const servicio = ServicioEnvios();

      // Act
      final resultado = servicio.cotizar(
        pesoGramos: 1000,
        calle: 'Mayor 1',
        codigoPostal: '28001',
        zona: Zona.internacional,
      );

      // Assert
      expect(resultado.fallo?.codigo, equals('fuera_cobertura'));
    });

    test('el camino de validación nunca lanza excepciones', () {
      // Arrange
      const servicio = ServicioEnvios();

      // Act & Assert
      expect(
        () => servicio.cotizar(
          pesoGramos: -1,
          calle: '',
          codigoPostal: 'x',
          zona: Zona.sur,
        ),
        returnsNormally,
      );
    });

    test('una calculadora con cobertura personalizada acepta internacional',
        () {
      // Arrange
      const calculadora = CalculadoraTarifa(
        cobertura: ZonaPermitida(<Zona>{
          Zona.centro,
          Zona.norte,
          Zona.sur,
          Zona.internacional,
        }),
      );

      // Act
      final total = calculadora.calcular(envio(zona: Zona.internacional));

      // Assert
      expect(total, equals(const Ok<Dinero>(Dinero(1645, 'EUR'))));
    });
  });
}
