package com.mindmaze.util;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.Base64;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 * Shared security, escaping, slug, and upload helpers for MindMaze servlets and JSPs.
 */
public final class SecurityUtil {

    private static final SecureRandom RANDOM = new SecureRandom();
    private static final Set<String> ALLOWED_IMAGE_EXTS = new HashSet<>(
            Arrays.asList(".png", ".jpg", ".jpeg", ".gif", ".webp"));

    private SecurityUtil() {
    }

    /** Returns true if the current session belongs to an authenticated admin. */
    public static boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return false;
        }
        Object role = session.getAttribute("role");
        return role != null && "admin".equalsIgnoreCase(role.toString());
    }

    /** Returns the session's CSRF token, generating one if absent. */
    public static String getOrCreateCsrfToken(HttpSession session) {
        if (session == null) {
            return "";
        }
        Object existing = session.getAttribute("csrfToken");
        if (existing instanceof String && !((String) existing).isEmpty()) {
            return (String) existing;
        }
        byte[] bytes = new byte[32];
        RANDOM.nextBytes(bytes);
        String token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
        session.setAttribute("csrfToken", token);
        return token;
    }

    /** Constant-time validation of the submitted csrfToken against the session token. */
    public static boolean isValidCsrf(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return false;
        }
        Object expected = session.getAttribute("csrfToken");
        String actual = request.getParameter("csrfToken");
        if (!(expected instanceof String) || actual == null) {
            return false;
        }
        return MessageDigest.isEqual(
                ((String) expected).getBytes(StandardCharsets.UTF_8),
                actual.getBytes(StandardCharsets.UTF_8));
    }

    /** Escapes HTML special characters to prevent XSS when rendering untrusted strings in JSPs. */
    public static String escapeHtml(Object value) {
        if (value == null) {
            return "";
        }
        String s = String.valueOf(value);
        StringBuilder sb = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '&':
                    sb.append("&amp;");
                    break;
                case '<':
                    sb.append("&lt;");
                    break;
                case '>':
                    sb.append("&gt;");
                    break;
                case '"':
                    sb.append("&quot;");
                    break;
                case '\'':
                    sb.append("&#x27;");
                    break;
                default:
                    sb.append(c);
            }
        }
        return sb.toString();
    }

    /** Normalizes a name or user-provided slug into a safe URL slug. */
    public static String toSlug(String raw) {
        if (raw == null) {
            return "";
        }
        String slug = raw.trim().toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-+|-+$", "");
        return slug;
    }

    /**
     * Validates and writes an uploaded image part to {@code uploadDirPath} using a UUID filename.
     * Returns the relative web path {@code image/games/<uuid><ext>}, or {@code null} if no file was supplied.
     */
    public static String saveImageUpload(Part imagePart, String uploadDirPath) throws IOException {
        if (imagePart == null) {
            return null;
        }
        String submitted = imagePart.getSubmittedFileName();
        if (submitted == null || submitted.trim().isEmpty()) {
            return null;
        }
        String baseName = Paths.get(submitted).getFileName().toString().trim();
        int dotIdx = baseName.lastIndexOf('.');
        String ext = dotIdx >= 0 ? baseName.substring(dotIdx).toLowerCase(Locale.ROOT) : "";
        if (!ALLOWED_IMAGE_EXTS.contains(ext)) {
            throw new IllegalArgumentException("Unsupported image file type: " + ext);
        }

        File uploadDir = new File(uploadDirPath);
        if (!uploadDir.exists() && !uploadDir.mkdirs()) {
            throw new IOException("Unable to create upload directory: " + uploadDirPath);
        }

        String safeName = UUID.randomUUID().toString() + ext;
        File target = new File(uploadDir, safeName);
        imagePart.write(target.getAbsolutePath());
        return "image/games/" + safeName;
    }

    /** Parses an integer parameter, returning {@code null} if missing or invalid. */
    public static Integer parseIntOrNull(String value) {
        if (value == null || value.trim().isEmpty()) {
            return null;
        }
        try {
            return Integer.valueOf(value.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
