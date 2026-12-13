import org.mindrot.jbcrypt.BCrypt;

public class HashTest {
    public static void main(String[] args) {
        if (args.length == 0 || args[0].isEmpty()) {
            System.out.println("Usage: java HashTest <password>");
            return;
        }
        String hash = BCrypt.hashpw(args[0], BCrypt.gensalt(10));
        System.out.println(hash);
    }
}
