void main() {
  String entrada = "Subi no ônibus";

  String textoLimpo = entrada
      .toLowerCase()
      .replaceAll(' ', '')
      .replaceAll('ô', 'o')
      .replaceAll('í', 'i')
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('ú', 'u');

  String textoInvertido = textoLimpo.split('').reversed.join('');
  print("Texto original: $entrada");
  print("Texto invertido: $textoInvertido");

  if (textoLimpo == textoInvertido) {
    print("Resultado: É um palíndromo!");
  } else {
    print("Resultado: Não é um palíndromo.");
  }
}
