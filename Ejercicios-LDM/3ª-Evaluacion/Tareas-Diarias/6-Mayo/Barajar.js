function crearBaraja() {
    // Crea un serie de 3 arrays que son los valores y la casa de las cartas, el tercero solo se define por ahora
    const palos = ['Corazones', 'Diamantes', 'Tréboles', 'Picas'];
    const valores = ['As', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K'];
    const baraja = [];

    // Hace un for anidado, lo que hace es seleccionar una de las casas como base, luego cada uno de los valores individuales para poder hacer el mazo ordenado
    for (const palo of palos) {
        for (const valor of valores) {
            baraja.push(` ${valor} de ${palo}`);
        }
    }

    return baraja;
}
const baraja = crearBaraja();

// Crea una funcion nueva que se dedica a "ordenar" los valores segun el valor que compare para el array, contra mas bajo sea su valor en este sort, mas lejos estara en el array final, y contra mas alto mas cerca del inicio estara, se debe usar - 0.5 porque si usamos otro valor tendria tendencia a ordenar por el extremo mas cercano, es decir, si ponemos 2, nos saldra todas las cartas ordenadas a la inversa, y lo mismo con valores negativos alejados del 0.5
function shuffleArray(array) {
    return array.sort(() => Math.random() - 0.5);
  }
  
  const shuffledArray = shuffleArray(baraja);
  document.write(shuffledArray);