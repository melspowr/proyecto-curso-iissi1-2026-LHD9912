# WILLCHO

## Miembros del grupo L2-ABS-2

1. Alberto Ortega, Iván
1. Andújar Cruz, Juan Carlos
1. Baselga Molina, Álvaro María
1. Casero Calvo, Iván

## 1. Introducción al problema

Ante la privatización de recursos académicos como apuntes y esquemas entre otros documentos y debido a los abusivos precios de suscripciones o anuncios constantes, se busca crear una red de apuntes públicos y gratuitos, con una mejor organización y reducción de anuncios, con el objetivo de crear una gran base de usuarios activos atrayendolos gracias a las mejoras de calidad de vida en comparación a las alternativas y mediante la implementación distintiva de los lienzos, permitiendo dar rienda suelta a la creatividad a la hora de elaborar el material pertinente.

La creación de los lienzos propios contaría con diversas formas de rellenarlos, aceptando una gran cantidad de formatos, desde texto introducido mediante teclado, el trazo con infinidad de opciones (texto, dibujos, esquemas, croquis con diferentes colores, tamaños y pinceles), las imágenes, los hipervínculos...  Siendo capaz de gestionar cada lienzo por capas, cada usuario dentro del lienzo por roles (estos roles estarán organizados en forma de cascada, siendo el orden: lector, editor y propietario del lienzo, los permisos de cada rol contará los permisos de roles anteriores además de nuevos permisos, siendo estos roles propios de cada usuario en cada lienzo específico), organizarlos mediante el uso de carpetas personales o públicas y categorías para que el usuario pueda navegar con facilidad. Además de poder dejar comentarios para dar feedback a los creadores. Para asegurar una mejor experiencia, el usuario será capaz de copiar los lienzos existentes permitiendo esto la realización de cambios sobre ellos y asegurando así de que el material entra en las necesidades del usuario, obligando a mostrar en el lienzo bifurcado cual es su lienzo origen para dar crédito a los creadores originales.

El proyecto está principalmente orientado hacia los estudiantes, sin embargo debido a la libertad de creación que suponen los lienzos buscamos la inclusión de entornos laborales más confidenciales, por lo que se permite la posibilidad de privatizar los lienzos y otorgar un espacio más íntimo. En el entorno académico se recomienda el uso de lienzos para trabajos grupales, con posibilidad de privatizar el lienzo, y colaboraciones a la hora de desarrollar apuntes ya que gracias al sistema de capas permite libertad propia y total a cada uno de los editores del lienzo, e incluso da la posibilidad a otros estudiantes fuera del grupo de trabajo a aportar ideas o correcciones gracias a los comentarios, contando además de las distintas herramientas de trabajo, haciendo a esta aplicación el mejor lugar para trabajar.

## 2. Glosario de términos

- Copyleft: naturaleza de las licencias que dan libertad al usuario. Estas licencias deben de coincidir con la definición de la asociación GNU: [https://www.gnu.org/philosophy/free-sw.html](https://www.gnu.org/philosophy/free-sw.html)

- Servicio: el conjunto que ofrecemos, este incluye pero no se limita a: la página web, la aplicación y la base de datos.

- Objetos: estos contenidos introducidos por los usuarios en un lienzo, esto incluye pero no se limita a: los trazos, imágenes, videos y documentos.

- Lienzo: sección del servicio en el que se añaden los objetos.

- Bifurcación: copia de un lienzo existente por parte de un usuario. Esta copia deberá de respetar las condiciones impuestas por la licencia del creador original.

## 3. Visión general del sistema

### 3.1. Requisitos generales

- Gestión de lienzos: Como usuario de la aplicación quiero poder organizar lienzos en carpetas para un mayor orden, valorarlos, comentarlos, bifurcarse para aportar en futuras búsquedas, facilitar la lectura y edición de estos.

- Control sobre el lienzo: Como propietario de un lienzo, quiero ser el único capaz de gestionar los roles de mis documentos, añadir categorías, nombrarlos y privatizarlos, para particularizar mi lienzo.

- Herramientas de entrada: Como editor de un lienzo, quiero tener la opción de escribir tanto mediante trazos, como con teclado además de poder importar imágenes, para adaptarme a mi dispositivo y enriquecer los apuntes.

- Búsqueda de lienzos: Como lector, quiero ser capaz de centrar mi búsqueda en base a las valoraciones, número de comentarios y categorías de los lienzos, para encontrar el que más me convenga.


### 3.2. Usuarios del sistema
- Usuario registrado:  Personas que tienen acceso a la plataforma para crear sus propias carpetas, buscar lienzos públicos, editar su perfil y hacer bifurcaciones de apuntes públicos de la comunidad.

- Propietario: Es el creador original de un documento. Tiene el control total sobre ese lienzo, puede cambiar su privacidad (público/privado), eliminarlo, gestionar las categorías y asignar roles a otros usuarios como el de editor (y el de lector en caso de que sea un lienzo privado).

- Editor:  Usuario perteneciente a un lienzo con permisos de modificación. Pueden añadir contenido (texto, trazos, imágenes) trabajando exclusivamente en sus propias capas independientes. Además, tiene acceso al chat interno del lienzo para coordinarse con el propietario y otros editores.

- Lector: Usuario que accede a un lienzo (público o mediante invitación) en modo de solo lectura. No puede cambiar el contenido del apunte ni participar en el chat de editores, pero puede interactuar dejando comentarios y valorando el documento. En un lienzo público, todo usuario registrado es lector; en un lienzo privado solo lo son los invitados por el propietario.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

##### R.F.01. Consultar información de chats
Como participante de un chat quiero consultar en los chats los participantes de este y el historial de mensajes con sus respectivas fechas y horas.

##### R.F.02. Administrar lienzos
Como propietario de un lienzo quiero poder consultar el nombre de las carpetas donde están guardadas, las diferentes categorías atribuidas a mi lienzo y la lista de usuarios que accede a mi lienzo junto con sus roles.

##### R.F.03. Consultar datos personales
Como usuario quiero poder consultar mis datos personales cuando lo necesite.

##### R.F.04. Consultar rango en el lienzo
Como usuario quiero poder consultar quien es el propietario del lienzo y que rol tengo dentro de eso mismo lienzo.

##### R.F.05. Consultar información del lienzo
Como usuario me gustaría poder ver la categoría del lienzo antes de acceder a este para comprender mejor el tema que abarca.

##### R.F.06.  Comparar comentarios
Como lector de lienzos quiero poder ver mis comentarios y los de otros usuarios y ordenarlos por fecha.

##### R.F.07. Consultar relación comentarios-lienzo
Como propietario de un lienzo, quiero ver sus categorías junto a sus comentarios para moderar su contenido.

##### R.F.08. Administrar el chat
Como propietario del lienzo, quiero poder consultar el rol del usuario que haya escrito el mensaje además de su fecha de envio.

##### R.F.09. Gestionar carpetas personales
Como usuario quiero ver cuántas carpetas y subcarpetas tengo y poder ordenarlas por fecha de creación.

##### R.F.10. Histórico de la valoración de los lienzos
Como usuario, quiero ver las fechas de los comentarios de un mismo usuario y ver un histórico de sus valoraciones en distintos lienzos.

#### 4.1.1. Requisitos de información

##### R.I.01. Lienzo
Como desarrollador de la aplicación necesito tener la siguiente información sobre los lienzos para una mayor organización:
- Fecha de creación.
- Registro de cambios (opcional).
- Valoración global.
- Nombre.
- Visibilidad.
- Fecha de Eliminación (opcional).
- Licencia.
- Lienzo de origen (opcional).

##### R.I.02. Mensaje 
Como usuario quiero tener la siguiente información sobre los mensajes para mantener el control sobre los chats:
- Contenido.
- Fecha y hora del envío.

##### R.I.03. Usuario
Como desarrollador quiero escribir la siguiente información sobre los usuarios para poder mantenerlos todos identificados:
- Nombre del usuario.
- Correo del usuario.
- Contraseña.
- Fecha y hora de baja (opcional).
  
##### R.I.04. Carpeta
Como desarrollador quiero poder acceder a la siguiente información sobre mis carpetas para tener mis archivos más ordenados:
- Nombre de la carpeta.
- Fecha de creación.
- Carpeta padre (opcional). 
- Descripción (opcional).
- Visibilidad

##### R.I.05. Comentario
Como desarrollador quiero incluir la siguiente información sobre los comentarios para saber la opinión de las personas:
- Contenido.
- Fecha de los comentarios.
- Valoración, entre 0 y 5 (opcional).

##### R.I.06. Rol
Como desarrollador quiero saber lo siguiente sobre los roles para administrar lo que pueda hacer cada usuario, solo se registran roles para propietarios, editores y lectores invitados a lienzos privados:
- Tipo del rol (Propietario, Editor, Lector).

##### R.I.07. Chat
Como desarrollador quiero acceder a la siguiente información sobre los chats para ser consciente de cómo está compuesto el chat:
- Descripción (opcional).
- Fecha de creación.

##### R.I.08. Categoría
Como desarrollador quiero saber la siguiente información sobre la categoría para saber cómo catalogar mi lienzo:
- Nombre.

##### R.I.09. Capa
Como desarrollador quiero saber las siguientes propiedades de las capas para saber quién está aportando al lienzo:
- Contenido (opcional).
- Fecha y hora de creación.
- Fecha y hora de eliminación (opcional).

##### R.I.10. Licencia
Como desarrollador quiero conocer la siguiente información sobre las licencias para asegurar que los lienzos respetan las condiciones copyleft:
- Nombre.

#### 4.1.2. Reglas de negocio

##### R.N.01. Control de escritura sobre el lienzo

El sistema debe validar que la acción de escritura esté bloqueada para todos aquellos usuarios que no cuenten con el rol de editor o de propietario en ese lienzo.

**Prueba de aceptación**

- Melo, que tiene el rol de editor en el lienzo "Apuntes recursividad", añade un trazo en su capa y el sistema permite la operación, guardándola en el registro de cambios.

- Ivan, que tiene el rol de lector en el lienzo "Modelado Conceptual paso a paso", intenta añadir texto en el lienzo y el sistema bloquea la escritura mostrando un error, sin modificar el lienzo.

##### R.N.02. Categorización obligatoria de los lienzos

Para garantizar que la plataforma de apuntes mantenga un orden óptimo en las búsquedas, todo lienzo debe estar vinculado obligatoriamente a al menos una categoría. El sistema impedirá crear un lienzo si no se le ha asignado una categoría válida, ni eliminar la ultima categoría asignada a este.

**Prueba de aceptación**

- Lu asigna la categoría "Programación" a su lienzo y lo crea como público, el sistema valida que tiene asociada al menos una categoría y permite la publicación.

- Lu intenta crear como público un lienzo sin ninguna categoría asignada y el sistema impide la creación mostrando un error por medio de la aplicación.

##### R.N.03. Control sobre las autovaloraciones

El sistema no permitirá que el usuario creador (Propietario) ni los editores de un lienzo publique comentarios con valoración en su propio documento. Esto se hace para evitar que el autor infle artificialmente la nota de sus apuntes.

**Prueba de aceptación**

- Ivan, que no es el propietario del lienzo "Modelado Conceptual paso a paso", publica un comentario con valoración 4.5 y el sistema lo guarda y recalcula la valoración global del lienzo.

- Lu, que es la propietaria de su lienzo, intenta publicar en él un comentario con valoración 5 y el sistema lo rechaza mostrando un error, sin guardar el comentario ni modificar la valoración global.

##### R.N.04. Eliminación de lienzos

Por la sanidad del servicio. La eliminación de una cuenta no implica la eliminación inmediata de sus creaciones ni contribuciones. En caso de querer eliminar una capa o lienzo, estos tendrán un temporizador de siete días hasta ser definitivamente eliminados, pudiendo ser bifurcados en ese proceso por otro usuario.

**Prueba de aceptación**

- Tratar de eliminar un lienzo que ya está en este proceso semanal da error, y esta acción no debe haber realizado cambios en el temporizador.

- La interacción de eliminar una capa, pone a la misma en un purgatorio de 7 días antes de ser eliminada.

##### R.N.05. Licencias

La plataforma tendrá un rango limitado de licencias permitidas. Todas ellas copyleft, asegurando la posibilidad de clonar un proyecto y contribuir, el lienzo bifurcado hereda la licencia del origen y no puede cambiarla.

**Prueba de aceptación**

- La colocación de una licencia desconocida debe de dar error, y dar la opción de enviar dicha licencia al propietario del servicio.

- La licencia está registrada en la base de datos como permitida y el lienzo se publica.

##### R.N.06. Dueño único

Un lienzo no puede tener más de un propietario. El sistema impedirá asignar el rol de propietario a un usuario si el lienzo ya tiene otro propietario. La propiedad solo puede transferirse a un editor del lienzo, y el propietario anterior pasa a ser editor.

**Prueba de aceptación**

- Lu, que es la propietaria del lienzo "Apuntes ADDA", intenta nombrar propietario a Melo, que es editor, sin dejar ella de serlo. El sistema lo rechaza mostrando un error y los roles del lienzo no cambian.

- Lu transfiere la propiedad de "Apuntes ADDA" a Melo. Lu pasa a ser editora, Melo pasa a ser propietario, el sistema permite la operación y el lienzo conserva un único propietario.

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Modelo Conceptual](docs/Modelo%20Conceputal%20IISSI.jpg)

### 5.2. Escenarios de prueba
Para comprobar el modelo, se presentan los siguientes escenarios con sus respectivos diagramas de objetos

##### ESCENARIO DE PRUEBA EP-01: Editor modifica el lienzo
**Objetivo** Comprobar que un usuario (editor) puede acceder y realizar cambios dentro de un lienzo donde es editor

**Descripción textual:** El usuario Melo accede al lienzo que quiere editar. Posteriormente accede a este lienzo donde su rol es de editor y realiza un cambio en su respectiva capa. El sistema valida que Melo es editor dentro del lienzo, además de validar que dentro del mismo lienzo es propietario de la capa a editar y se permite la operación.

**Objetos involucrados:**
- u1: Usuario (nombre="Melo", contraseña="contraseña1", correo="melspowr@yahoo.com")
- l1: Lienzo (fechaCreacion=01/09/2026, valoracionGlobal=null, nombre="Apuntes recursividad", registroCambios=null, esPublico=True)
- r1: Rol (tipoRol=Editor) asociado a Lienzo y a Usuario
- c1: Capa (contenido="Mi primer lienzo", fechaCreacion=05/09/2026, fechaEliminacion=Null)
- li1: Licencia (nombre="Creative Commons BY-SA 4.0")
- ca1: Categoria (nombre="Programación")

![Escenario de Prueba 1](docs/EP1.jpg)

##### ESCENARIO DE PRUEBA EP-02: Propietario categoriza el lienzo
**Objetivo:** Comprobar que el sistema impide crear un lienzo sin nombre ni categoría y que el propietario puede completarlos.

**Descripción textual:** Lu intenta guardar el lienzo sin nombre ni categoría y el sistema lo rechaza. Lu completa los datos y el sistema valida que es la propietaria, que el nombre y la categoría están permitidas y los guarda.

**INTENTO DE CREACION DE LIENZO**

**Objetos involucrados:** 
- u2: Usuario (nombre="Lu", contraseña="contraseña2", correo="Lusilu@gmail.com")
- l2: Lienzo (fechaCreacion=04/11/26, valoracionGlobal=null, nombre=null, registroCambios=null, esPublico=False)
- r2: Rol (tipoRol=Propietario) asociado a Lienzo y a Usuario
- li2: Licencia (nombre="Creative Commons BY-SA 4.0")
- ca2: Categoria (nombre=null)

![Escenario de Prueba 2.1](docs/EP2.1.jpg)


**CAMBIOS REALIZADOS TRAS EL RECHAZO DEL INTENTO**

- u2: Usuario (nombre="Lu", contraseña="contraseña2", correo="Lusilu@gmail.com")
- l2: Lienzo (fechaCreacion=04/11/26, valoracionGlobal=null, nombre="Apuntes Lógica", registroCambios=null, esPublico=False)
- r2: Rol (tipoRol=Propietario) asociado a Lienzo y a Usuario
- li2: Licencia (nombre="Creative Commons BY-SA 4.0")
- ca2: Categoria (nombre="Lógica Informática ETSII")

![Escenario de Prueba 2.2](docs/EP2.2.jpg)

##### ESCENARIO DE PRUEBA EP-03: Lector organiza y valora
Objetivo: Comprobar que un usuario (lector) puede comentar y guardar lienzos en carpetas siendo necesario que el sistema verifique si el lienzo no es propio

**Descripción textual:** El usuario Ivan accede como lector a un lienzo y procede a dejar un comentario sobre el mismo. El sistema valida que Ivan no es el propietario del lienzo ni un editor y que el comentario y valoración están permitidas y se permite la operación

**Objetos involucrados:**
- u3: Usuario (nombre="Ivan", contraseña="contraseña3", correo="Darka17@gmail.com")
- l3: Lienzo (fechaCreacion=01/11/26, valoracionGlobal=4.5, nombre="Modelado Conceptual paso a paso", registroCambios=null, esPublico=True)
- r3: Rol (tipoRol=Lector) asociado a Lienzo y a Usuario
- cr3: Carpeta (nombre="ISSI", fechaCreacion=18/09/2026,descripción="Apuntes, exámenes, ejercicios y modelos para el estudio",esPublico=True)
- cm3: Comentario (contenido="Magníficos apuntes sobre el modelado conceptual, recomiendo hacer más hincapié en las relaciones entre entidades",fechaComentario=04/11/2026, valoración=4.5)
- li3: Licencia (nombre="Creative Commons BY-SA 4.0")
- ca3: Categoria (nombre="IISSI ETSII")

![Escenario de Prueba 3](docs/EP3.jpg)

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los requisitos de información y los elementos del modelo conceptual:

|        | Lienzo | Mensaje | Usuario | Carpeta | Comentario | Rol | Chat | Categoría | Capa | Licencia | R.1.Tamaño del texto | R.2.Dueño único |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RI-1    | X |   | X | X | X | X | X | X | X | X |   | X |
| RI-2    |   | X |   |   |   |   | X |   |   |   | X |   |
| RI-3    | X |   | X |   | X | X |   |   | X |   |   |   |
| RI-4    | X |   |   | X |   |   |   |   |   |   |   |   |
| RI-5    | X |   | X |   | X |   |   |   |   |   |   |   |
| RI-6    | X |   | X |   |   | X |   |   |   |   |   |   |
| RI-7    | X | X |   |   |   |   | X |   |   |   |   |   |
| RI-8    | X |   |   |   |   |   |   | X |   |   | X |   |
| RI-9    | X |   | X |   |   |   |   |   | X |   |   |   |
| RI-10   |   |   |   |   |   |   |   |   |   | X |   |   |

Continuación de la tabla anterior:

|        | Es gestionada | Forma parte de | Participa | Emite | Publicado en | Es guardado en | Se clasifica en | Es contenido en | Contiene | Envía | Pertenece a | Se rige por | Bifurca de | Es subcarpeta de |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RI-1   |   | X | X |   | X | X | X | X |   |   |   | X | X |   |
| RI-2   |   |   |   |   |   |   |   |   | X |   |   |   |   |   |
| RI-3   | X |   | X | X |   |   |   |   |   |   |   |   |   |   |
| RI-4   |   |   |   |   |   | X |   |   |   |   |   |   |   | X |
| RI-5   |   |   |   | X | X |   |   |   |   |   |   |   |   |   |
| RI-6   |   |   | X |   |   |   |   |   |   |   |   |   |   |   |
| RI-7   |   |   |   |   |   |   |   | X | X |   |   |   |   |   |
| RI-8   |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| RI-9   | X | X |   |   |   |   |   |   |   |   |   |   |   |   |
| RI-10  |   |   |   |   |   |   |   |   |   |   |   | X |   |   |

- Matriz de trazabilidad entre las reglas de negocio y los elementos del modelo conceptual:

|        | Lienzo | Mensaje | Usuario | Carpeta | Comentario | Rol | Chat | Categoría | Capa | Licencia | R.1.Tamaño del texto | R.2.Dueño único |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RN-1   | X |   | X |   |   | X |   |   | X |   |   |   |
| RN-2   | X |   |   |   |   |   |   | X |   |   |   |   |
| RN-3   | X |   | X |   | X | X |   |   |   |   |   | X |
| RN-4   | X |   | X |   |   |   |   |   | X |   |   |   |
| RN-5   | X |   |   |   |   |   |   |   |   | X |   |   |
| RN-6   | X |   | X |   |   | X |   |   |   |   |   | X |

Continuación de la tabla anterior:

|        | Es gestionada | Forma parte de | Participa | Emite | Publicado en | Es guardado en | Se clasifica en | Es contenido en | Contiene | Envía | Pertenece a | Se rige por | Bifurca de | Es subcarpeta de |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RN-1   | X | X | X |   |   |   |   |   |   |   |   |   |   |   |
| RN-2   |   |   |   |   |   |   | X |   |   |   |   |   |   |   |
| RN-3   |   |   | X | X | X |   |   |   |   |   |   |   |   |   |
| RN-4   | X | X |   |   |   |   |   |   |   |   |   |   | X |   |
| RN-5   |   |   |   |   |   |   |   |   |   |   |   | X | X |   |
| RN-6   |   |   | X |   |   |   |   |   |   |   |   |   |   |   |

- Matriz de trazabilidad entre los requisitos funcionales y los elementos del modelo conceptual:

|        | Lienzo | Mensaje | Usuario | Carpeta | Comentario | Rol | Chat | Categoría | Capa | Licencia | R.1.Tamaño del texto | R.2.Dueño único |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RF-1   |   | X | X |   |   |   | X |   |   |   | X |   |
| RF-2   | X |   | X | X |   | X |   | X | X |   |   |   |
| RF-3   |   |   | X |   |   |   |   |   |   |   |   |   |
| RF-4   | X |   | X |   |   | X |   |   |   |   |   | X |
| RF-5   | X |   |   |   |   |   |   | X |   |   |   |   |
| RF-6   | X |   | X |   | X |   |   |   |   |   |   |   |
| RF-7   | X |   |   |   | X |   |   | X |   |   |   |   |
| RF-8   |   |   | X |   |   | X | X |   |   |   |   |   |
| RF-9   |   |   |   | X |   |   |   |   |   |   |   |   |
| RF-10  |   | X | X |   |   |   |   |   |   |   |   |   |

Continuación de la tabla anterior:

|        | Es gestionada | Forma parte de | Participa | Emite | Publicado en | Es guardado en | Se clasifica en | Es contenido en | Contiene | Envía | Pertenece a | Se rige por | Bifurca de | Es subcarpeta de |
|:-------|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| RF-1   |   | X | X |   |   |   |   |   |   | X |   |   |   |   |
| RF-2   | X |   | X |   |   |   |   |   |   |   |   |   |   |   |
| RF-3   |   |   |   | X |   |   |   |   |   |   |   |   |   |   |
| RF-4   | X |   |   |   |   |   |   |   |   |   |   |   |   |   |
| RF-5   | X |   | X |   |   |   |   |   |   |   |   |   |   |   |
| RF-6   |   | X |   |   |   |   |   | X |   |   |   |   |   |   |
| RF-7   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
| RF-8   | X | X |   |   | X |   |   |   |   | X |   |   |   |   |
| RF-9   |   |   |   |   |   |   |   |   |   |   | X |   |   | X |
| RF-10  |   |   | X |   |   |   |   |   |   |   |   |   |   |   |


## 7. Modelo relacional en 3FN

Usuarios(id, nombre, correo, contraseña, fechaBaja)
  PK(id)
  AK(correo)

Licencias(id, nombre)
  PK(id)
  AK(nombre)

Lienzos(id, nombre, fechaCreacion, registroCambios, esPublico, fechaEliminacion, lienzoOrigenId, licenciaId)
  PK(id)
  FK(lienzoOrigenId)/Lienzos
  FK(licenciaId)/Licencias

Roles(id, usuarioId, lienzoId, tipoRol)
  PK(id)
  FK(usuarioId)/Usuarios
  FK(lienzoId)/Lienzos
  AK(usuarioId, lienzoId)

Capas(id, lienzoId, usuarioId, fechaCreacion, contenido, fechaEliminacion)
  PK(id)
  FK(lienzoId)/Lienzos
  FK(usuarioId)/Usuarios

Comentarios(id, lienzoId, usuarioId, contenido, fechaComentario, valoracion)
  PK(id)
  FK(lienzoId)/Lienzos
  FK(usuarioId)/Usuarios

Chats(id, lienzoId, descripcion, fechaCreacion)
  PK(id)
  FK(lienzoId)/Lienzos
  AK(lienzoId)

Mensajes(id, chatId, usuarioId, contenido, fechaHora)
  PK(id)
  FK(chatId)/Chats
  FK(usuarioId)/Usuarios

Categorias(id, nombre)
  PK(id)
  AK(nombre)

LienzosCategorias(id, lienzoId, categoriaId)
  PK(id)
  FK(lienzoId)/Lienzos
  FK(categoriaId)/Categorias
  AK(lienzoId, categoriaId)

Carpetas(id, usuarioId, nombre, fechaCreacion, descripcion, carpetaPadreId, esPublico)
  PK(id)
  FK(usuarioId)/Usuarios
  FK(carpetaPadreId)/Carpetas

LienzosCarpetas(id, lienzoId, carpetaId)
  PK(id)
  FK(lienzoId)/Lienzos
  FK(carpetaId)/Carpetas
  AK(lienzoId, carpetaId)
  
### 7.1.  Justificación de la estrategia de transformación de jerarquías

En nuestro modelo conceptual no existen jerarquías de herencia, por lo que no ha sido necesario aplicar ninguna estrategia de transformación hacia el modelo relacional (como tabla única o tabla por subclase).

Aunque en el sistema existan distintos tipos de usuario (Propietario, Editor y Lector), no tiene sentido modelarlos como subclases de Usuario porque el rol no es algo fijo de cada persona, sino que depende de cada lienzo concreto. Un mismo usuario puede ser propietario de sus propios apuntes y, al mismo tiempo, editor o lector en otros lienzos. Además todos los usuarios comparten exactamente los mismos atributos (nombre, correo, contraseña, fechaBaja) y solo cambian sus permisos.

Por esto, hemos resuelto los roles mediante una tabla intermedia Roles y el atributo enumerado tipoRol (propietario, editor, lector), asegurando con las claves ajenas (usuarioId, lienzoId) que un usuario solo tenga un rol por lienzo. Los permisos en cascada (donde cada nivel incluye los del anterior) lo gestionará la aplicación, manteniendo el esquema relacional más simple.
