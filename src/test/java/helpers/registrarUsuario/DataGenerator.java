package helpers.registrarUsuario;

import java.security.SecureRandom;

public class DataGenerator {

  private static final String REGEX = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
  private static final SecureRandom RANDOM = new SecureRandom();

  public static String generarId16() {
    StringBuilder sb = new StringBuilder(16);
    for (int i = 0; i < 16; i++) {
      sb.append(REGEX.charAt(RANDOM.nextInt(REGEX.length())));
    }
    return sb.toString();
  }
}
