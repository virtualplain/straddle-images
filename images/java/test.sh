java -version
mkdir -p project/src/main/java && cd project
echo 'public class Main { public static void main(String[] args) { System.out.println("hello"); } }' >src/main/java/Main.java
cat >pom.xml <<'XML'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>example</groupId>
  <artifactId>project</artifactId>
  <version>1</version>
  <properties>
    <maven.compiler.release>25</maven.compiler.release>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
  </properties>
</project>
XML
mvn --batch-mode --no-transfer-progress package
java -cp target/project-1.jar Main
printf 'plugins { id("application") }\nrepositories { mavenCentral() }\ndependencies { implementation("com.google.guava:guava:33.4.0-jre") }\napplication { mainClass = "Main" }\n' >build.gradle.kts
echo 'rootProject.name = "project"' >settings.gradle.kts
gradle --no-daemon run
