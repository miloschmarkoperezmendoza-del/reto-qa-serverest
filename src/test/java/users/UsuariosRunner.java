package users;

import com.intuit.karate.junit5.Karate;

public class UsuariosRunner {

    @Karate.Test
    Karate testUsers() {

        return Karate.run("usuarios")
                .relativeTo(getClass());
    }
}
