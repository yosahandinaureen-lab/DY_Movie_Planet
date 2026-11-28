
 
package controlador;

import org.mindrot.jbcrypt.BCrypt;

public class GenerarClave {

    public static void main(String[] args) {

        String clave = "Cine123!";

        String hash = BCrypt.hashpw(
                clave,
                BCrypt.gensalt(10)
        );

        System.out.println("Hash BCrypt:");
        System.out.println(hash);
    }
}
