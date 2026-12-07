# Hoja de ruta · La Corona del Castillo

Estado del juego y lo que queda por hacer.

## Hecho

### Historia (6 capítulos)

| Capítulo | Día | Resumen |
|---|---|---|
| 1 · El día del Beneplácito | 5 de diciembre | En el Santuario del Castillo falta la corona de la Virgen. Primeras pistas y deducción: alguien hizo una copia de la llave. |
| 2 · La ferretería | 5 de diciembre | Bajada al centro de Yecla mientras los Tíos de las Punchas recorren las calles. ¿Quién compró la cera para el molde? |
| 3 · El Beso de la Bandera | 6 de diciembre | La Compañía desfila. Entre los tiradores está quien se llevó la corona; la corona vuelve a su sitio. |
| 4 · El manto de la Bajada | 7 de diciembre, de madrugada | El manto de la Bajada no aparece. Hay que encontrarlo antes de que la Virgen baje del Castillo. |
| 5 · La Bajada | 7 de diciembre | Acompañas a la procesión desde la Iglesia Vieja: tres vivas ante el Ayuntamiento, escaleras de la Plaza Mayor, calle Martínez Corbalán y calle España. La Virgen entra en el atrio, el Mayordomo de la Bandera rueda la bandera ante ella con los pajes y la Virgen entra por la puerta del crucero. Por el camino ayudas a Dani a reencontrarse con su yaya. |
| 6 · La medalla del Mayordomo | 8 de diciembre, por la tarde | Día de la Purísima. Joaquín, que fue Mayordomo de la Bandera hace cincuenta años, no encuentra la medalla que lleva prendida en la banda. Pistas en el atrio, la sacristía, la terraza del quiosco y la Plaza de España: ayer se cambiaron las bandas sin darse cuenta. Termina con la procesión de las 18:00 (por ahora, narrada). |

Cada capítulo termina con un tablero de deducción. Desde el botón **Capítulos** se ven los capítulos hechos y los que faltan: los terminados se pueden volver a jugar y los demás están bloqueados. Cada fallo resta una vida, y sin vidas se reinicia la misión.

### Escenarios

- **Santuario y Castillo:** fachada de sillería con dos torres, Museo Mariano y explanada.
- **Bajada a pie sin cortes** desde el Castillo hasta la calle del Concejal.
- **Bajada y subida en coche:** Camino del Castillo, Paso de la Bandera, P.º Barco de Ávila, C. Santo Cristo, C. Isabel la Católica y Plaza de la Asunción.
- **Centro de Yecla:**
  - Plaza Mayor, con el Ayuntamiento, la Torre del Reloj, el Auditorio y los soportales.
  - Calle Corredera, con sus comercios y la ferretería.
  - Iglesia Vieja.
- **Nuevo en el capítulo 5, el camino a la Basílica:**
  - Las escaleras de la Plaza Mayor ya se pueden bajar.
  - La calle peatonal Martínez Corbalán, que cruza la calle Niño Jesús.
  - La calle España.
  - El atrio con bolardos y cadenas.
  - La Plaza de España, con árboles, bancos, parque infantil, quiosco y el edificio de ladrillo con arcos.
  - La Basílica de la Purísima: fachada, torre, crucero con óculo y cúpula de franjas azules y blancas en espiral.

### Sistemas

- Reloj del juego, con luz según la hora (amanecer, atardecer y noche con farolas y ventanas encendidas), cielo con nubes y estrellas, y banderas al viento.
- Tráfico en la Corredera, la calle del Concejal y la carretera del Castillo, con atropellos y daños al coche. Durante la Bajada se corta el tráfico.
- Conducción con claxon y vida del coche.
- Maletín con las pruebas (tecla I) y cuaderno de pistas (tecla N).
- Voces grabadas para Encarna, Fulgencio y Ginés (carpeta `voces/`).
- Sonido ambiente: pájaros, murmullo, coches, campanas y salvas de arcabuz, con botón para encenderlo o apagarlo. Música de fondo descartada.
- Procesión animada en el capítulo 5: tres escuadras de arcabuceros formadas delante de la Virgen disparando durante todo el recorrido, Capitán, Alférez (Mayordomo de la Bandera) con dos pajes, andas con la Virgen, Mayordomos con banda celeste y más de 3.000 personas de público en las calles, la Plaza Mayor, la calle España y la Plaza de España (algo menos con «Gráficos: normal»).
- La puerta del crucero se abre cuando entra la Virgen y deja ver el interior con las velas.
- Los personajes te miran de frente al hablar y gesticulan; al escuchar asienten.
- Tras la Bajada el camarín del Santuario queda vacío: la Virgen está en la Basílica.
- Partida guardada en el navegador y botón para saltar una misión.

## Pendiente

### Mejoras ya pedidas

- **Mejores modelos de coche** (aplazado): carrocerías con más detalle, ruedas y luces.
- **Mejores gráficos en general:** texturas de fachadas y suelos, y personajes con más detalle.

### Ideas para siguientes capítulos (por confirmar)

- **Procesión del 8 de diciembre jugable** (siguiente paso): sale de la Basílica a las 18:00, pasa por la esquina de la Plaza de España y baja por la calle San Antonio hasta la Placeta de San Cayetano, llena de gente, donde se disparan los Castillicos (fuegos artificiales); vuelve por la calle San José y baja por la calle San Francisco hasta la esquina de la Plaza de España, donde el Alférez (Mayordomo de la Bandera), con el Capitán, juega la bandera ante la Virgen entre los arcabuces hasta que entra en la Basílica. Hay fotos y vídeo de referencia en Drive.
- Más recorridos reales de las fiestas, con fotos o planos de referencia como en la Bajada.
- **Voces naturales para todos los personajes con ElevenLabs** (pendiente de créditos: hacen falta unos 15.000-20.000 caracteres; el plan gratuito da 10.000 al mes). Mientras tanto se usa la voz del navegador, y las mujeres nunca reciben voz de hombre.

### Calidad

- La geografía de la Bajada es una versión estilizada hecha a partir de fotos y planos: se pueden afinar distancias, fachadas y alturas con más fotos.
- Revisar el rendimiento en móviles de gama baja (opción «Gráficos»).
- Pruebas automáticas de recorrido para cada capítulo (hoy se hacen con Playwright fuera del repositorio).

## Reglas del proyecto

- Ambientación fiel a las Fiestas de la Virgen de Yecla.
- Sin violencia y sin robos.
- Sin obras.
- Solo los hombres disparan los arcabuces.
- Sonido ambiente sin música y sin viento.
- El Mayordomo del Bastón (Capitán) y el de la Bandera (Alférez) cambian cada año.
