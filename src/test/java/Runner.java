import com.intuit.karate.junit5.Karate;

public class Runner {

    @Karate.Test
    Karate testApi() {
        return Karate.run()
                .tags("@buscarUsuario")   // ← aquí pones la etiqueta que quieres ejecutar
                .relativeTo(getClass());
    }

}




