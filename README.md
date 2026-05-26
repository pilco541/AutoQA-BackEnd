Descripción del proyecto
Este proyecto contiene pruebas automatizadas de API utilizando Karate DSL, un framework que combina testing, BDD y validación de servicios REST de forma simple y eficiente.
El objetivo es validar los endpoints del servicio, asegurando su correcto funcionamiento mediante pruebas funcionales, de contrato y de regresión.

Software necesario
- Java 8+
- Maven 3.6+
- IDE recomendado: IntelliJ IDEA
- Karate DSL (se instala automáticamente vía Maven)

Cómo ejecutar las pruebas
- Ejecutar pruebas por etiqueta (tag)
Desde el Runner (JUnit5)
return Karate.run("bdd")
        .tags("@A") <-- se ingresa la etiqueta que se desea probar
        .relativeTo(getClass());


Reportes
Karate genera reportes automáticamente en:
target/karate-reports/karate-summary.html

Abrir en el navegador para ver resultados detallados.

-------------------------------------------------------------
Estrategia de automatización y patrones utilizados
Estrategia de automatización
La estrategia aplicada en este proyecto se basa en:
1. Pruebas funcionales de API
- Validación de códigos de estado
- Validación de esquemas (contract testing)
- Validación de datos clave en el response
- Pruebas positivas y negativas
2. Pruebas de regresión
Cada ejecución asegura que cambios en el backend no rompan funcionalidades existentes.
3. Uso de tags para modularidad
- Permite ejecutar subconjuntos de pruebas
- Facilita pipelines CI/CD
- Permite separar smoke, regression, critical, etc.

Patrones utilizados
1. Patrón BDD (Given – When – Then)
Karate usa Gherkin para describir escenarios de forma clara y entendible.

3. Reutilización de lógica
- Variables globales
- Reutilización de headers y configuraciones
- Archivos .feature reutilizables como funciones
  
3. Validación de contrato
Uso de match y esquemas dinámico

4. Separación por carpetas
Organización por módulos o funcionalidades del API.

6. Runner centralizado
Permite ejecutar por carpeta, por tag o por feature.

 
 Beneficios de esta estrategia
- Fácil mantenimiento
- Alta legibilidad
- Escalable para nuevos endpoints
- Integración simple con CI/CD
- Reportes automáticos y claros
