package conexionBD;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.itextpdf.text.Document;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;

import model.TblFinanzas;

public class FinanzaDAO {

	private static final String ARCHIVO = "finanzas.dat";

    // Cargar datos desde archivo
    public synchronized List<TblFinanzas> cargar() {

        File archivo = new File(ARCHIVO);
        if (!archivo.exists()) {
            return new ArrayList<>();
        }

        try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(ARCHIVO))) {
            return (List<TblFinanzas>) ois.readObject();
        } catch (Exception e) {
            return new ArrayList<>();
        }
    }

    // Agregar nuevo registro
    public void agregar(TblFinanzas f) throws SQLException {
        String sql = "INSERT INTO tbl_finanzas (tipo, monto, descripcion, fecha) VALUES (?, ?, ?, ?)";

        try (Connection conn = ConectarBD.getConexion();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, f.getTipo());
            stmt.setDouble(2, f.getMonto());
            stmt.setString(3, f.getDescripcion());
            stmt.setString(4, f.getFecha());
            stmt.executeUpdate();
        }
    }

    // Listar todos
    public List<TblFinanzas> listar() throws SQLException {
        List<TblFinanzas> lista = new ArrayList<>();
        String sql = "SELECT * FROM tbl_finanzas";

        try (Connection conn = ConectarBD.getConexion();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                TblFinanzas f = new TblFinanzas();
                f.setIdmovimiento(rs.getInt("idmovimiento"));
                f.setTipo(rs.getString("tipo"));
                f.setMonto(rs.getDouble("monto"));
                f.setDescripcion(rs.getString("descripcion"));
                f.setFecha(rs.getString("fecha"));
                lista.add(f);
            }
        }
        return lista;
    }

    // Filtrar por tipo (Ingreso / Egreso)
    public List<TblFinanzas> listarPorTipo(String tipo) throws SQLException {
        List<TblFinanzas> lista = new ArrayList<>();
        String sql = "SELECT * FROM tbl_finanzas WHERE tipo = ?";

        try (Connection conn = ConectarBD.getConexion();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, tipo);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                TblFinanzas f = new TblFinanzas();
                f.setIdmovimiento(rs.getInt("idmovimiento"));
                f.setTipo(rs.getString("tipo"));
                f.setMonto(rs.getDouble("monto"));
                f.setDescripcion(rs.getString("descripcion"));
                f.setFecha(rs.getString("fecha"));
                lista.add(f);
            }
        }
        return lista;
    }

    // Total por tipo
    public double totalPorTipo(String tipo) throws SQLException {
        String sql = "SELECT SUM(monto) FROM tbl_finanzas WHERE tipo = ?";
        try (Connection conn = ConectarBD.getConexion();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, tipo);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        }
        return 0;
    }

    // Balance general (Ingresos - Egresos)
    public double balanceGeneral() throws SQLException {
        double ingresos = totalPorTipo("INGRESO");
        double egresos = totalPorTipo("EGRESO");
        return ingresos - egresos;
    }

    public void exportarReporte(String nombreArchivo) throws IOException, SQLException {
        // Asegúrate de que el nombre del archivo termine en .csv
        if (!nombreArchivo.toLowerCase().endsWith(".csv")) {
            nombreArchivo += ".csv";
        }
        
        // El separador de columnas que usará Excel (coma)
        final String SEPARATOR = ",";
        
        List<TblFinanzas> lista = listar(); // Usamos ListarFinanza si 'cargar' no existe

        // Usamos try-with-resources para asegurar el cierre del recurso
        try (BufferedWriter bw = new BufferedWriter(new FileWriter(nombreArchivo))) {
            
            // 1. Cabecera (Header) del CSV
            bw.write("ID" + SEPARATOR + "Fecha" + SEPARATOR + "Tipo" + SEPARATOR + "Monto (S/)" + SEPARATOR + "Descripción\n");
            
            // 2. Datos de los Movimientos
            for (TblFinanzas f : lista) {
                // Usamos el mismo formato de String para la fecha que usaste en el DAO
                // Asumiendo que f.getFecha() ya devuelve una cadena compatible (YYYY-MM-DD)
                String line = f.getIdmovimiento() + SEPARATOR + 
                              f.getFecha() + SEPARATOR + 
                              f.getTipo() + SEPARATOR + 
                              f.getMonto() + SEPARATOR + 
                              "\"" + f.getDescripcion().replace("\"", "\"\"") + "\""; // Envuelve la descripción entre comillas por si tiene comas
                bw.write(line + "\n");
            }

            // 3. Resumen y totales (Opcional, pero se mantiene la estructura)
            // Nota: Es mejor dejar los totales en líneas separadas o al final para no interferir con la estructura de tabla del CSV
            bw.write("\n\nRESUMEN FINANCIERO\n");
            bw.write("TOTAL REGISTROS" + SEPARATOR + lista.size() + "\n");
            bw.write("TOTAL INGRESOS" + SEPARATOR + totalPorTipo("INGRESO") + "\n");
            bw.write("TOTAL EGRESOS" + SEPARATOR + totalPorTipo("EGRESO") + "\n");
            bw.write("BALANCE" + SEPARATOR + balanceGeneral() + "\n");
            
            System.out.println("✅ Reporte CSV generado correctamente: " + nombreArchivo);

        } catch (SQLException e) {
            System.err.println("Error SQL al cargar los datos para exportar.");
            throw e; 
        } catch (IOException e) {
             System.err.println("Error de I/O al escribir el archivo.");
            throw e;
        }
    }
    
    
    public String generarBoletaPDF(int idmovimiento, String rutaArchivo) {
        try {
            Document document = new Document();
            PdfWriter.getInstance(document, new FileOutputStream(rutaArchivo));
            document.open();

            // Simulación de datos (reemplaza con consulta real)
            document.add(new Paragraph("==================================="));
            document.add(new Paragraph("           BOLETA DE MOVIMIENTO"));
            document.add(new Paragraph("==================================="));
            document.add(new Paragraph("ID Movimiento: " + idmovimiento));
            document.add(new Paragraph("Fecha: " + new java.util.Date()));
            document.add(new Paragraph("Monto: S/ 120.50"));
            document.add(new Paragraph("Descripción: Pago de combustible"));
            document.add(new Paragraph("-----------------------------------"));
            document.add(new Paragraph("Gracias por su registro."));
            document.close();

            return rutaArchivo;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
