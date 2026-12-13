import com.mindmaze.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class TestUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain;charset=UTF-8");

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                response.getWriter().println("Database connection failed.");
                return;
            }

            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM users");
                 ResultSet rs = ps.executeQuery()) {
                int count = rs.next() ? rs.getInt(1) : 0;
                response.getWriter().println("DB Connected Successfully!");
                response.getWriter().println("Total Users = " + count);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database query failed.");
        }
    }
}
