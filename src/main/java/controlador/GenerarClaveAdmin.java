package controlador;
import org.mindrot.jbcrypt.BCrypt;

public class GenerarClaveAdmin {

    public static void main(String[] args) {

        String clave = "AdminCine2026!";

        String hash = BCrypt.hashpw(
            clave,
            BCrypt.gensalt(12)
        );

        System.out.println("Hash BCrypt:");
        System.out.println(hash);
    }
}