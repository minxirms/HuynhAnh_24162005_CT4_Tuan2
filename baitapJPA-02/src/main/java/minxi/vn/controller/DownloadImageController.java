package minxi.vn.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.apache.commons.io.IOUtils;

import minxi.vn.utils.Constant;

@WebServlet(urlPatterns = { "/image" })
public class DownloadImageController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fileName = req.getParameter("fname");
        if (fileName == null || fileName.isEmpty()) {
            return;
        }

        File file = new File(Constant.UPLOAD_DIR + File.separator + fileName);
        if (file.exists()) {
            resp.setContentType(getServletContext().getMimeType(file.getName()));
            FileInputStream fis = new FileInputStream(file);
            IOUtils.copy(fis, resp.getOutputStream());
            fis.close();
        }
    }
}