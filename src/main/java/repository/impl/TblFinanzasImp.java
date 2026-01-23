package repository.impl;

import java.io.BufferedWriter;
/*import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;*/
import java.io.FileWriter;
import java.io.IOException;
/*import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;*/
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;

import com.itextpdf.text.BaseColor;
import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.PageSize;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.Phrase;
import com.itextpdf.text.Rectangle;
import com.itextpdf.text.pdf.BaseFont;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import conexionBD.ConectarBD;
import model.TblFinanzas;
import repository.IFinanzas;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class TblFinanzasImp implements IFinanzas{

	//private static final String ARCHIVO="finanzas.txt";
	
	@Override
	public List<TblFinanzas> ListarFinanza() {
		 List<TblFinanzas> lista = new ArrayList<>();
	        String sql = "SELECT * FROM movimientofinanciero";
	        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
	        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
	             ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                TblFinanzas fin = new TblFinanzas();
	                fin.setIdmovimiento(rs.getInt("idmovimiento"));
	                fin.setFecha(rs.getString("fecha"));
	                fin.setTipo(rs.getString("tipo"));
	                fin.setMonto(rs.getDouble("monto"));
	                fin.setDescripcion(rs.getString("descripcion"));
	                
	                lista.add(fin);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return lista;
	}

	@Override
	public int AgregarFinanza(TblFinanzas fin) {
		String sql = "INSERT INTO movimientofinanciero VALUES (NULL, ?, ?, ?, ?)";
	    PreparedStatement ps = null;
	    int generatedId = -1; // Valor predeterminado de error
	    
	    try (Connection conn = ConectarBD.getConexion()){ // Usamos try-with-resources con la conexión
	        // Especificamos que queremos las claves autogeneradas
	        ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS); 
	        
	        ps.setString(1, fin.getFecha());
	        ps.setString(2, fin.getTipo());
	        ps.setDouble(3, fin.getMonto());
	        ps.setString(4, fin.getDescripcion());
	        
	        int r = ps.executeUpdate();
	        if (r > 0) {
	            System.out.println("✅ Registro financiero agregado correctamente.");
	            
	            // Obtener el ID generado
	            ResultSet rs = ps.getGeneratedKeys();
	            if (rs.next()) {
	                generatedId = rs.getInt(1); // El primer campo es el ID
	            }
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	        // Propagar la excepción para que el servicio REST la maneje
	        throw new RuntimeException("Error SQL al agregar finanza", e);
	    }
	    return generatedId;
		
	}

	@Override
	public TblFinanzas buscarFinanza(Integer id) {
        TblFinanzas fin = null;
        String sql = "SELECT * FROM movimientofinanciero WHERE idmovimiento=?";
        PreparedStatement ps = null;
        try  {
        	ps = ConectarBD.getConexion().prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                fin = new TblFinanzas();
                fin.setIdmovimiento(rs.getInt("idmovimiento"));
                fin.setFecha(rs.getString("fecha"));
                fin.setTipo(rs.getString("tipo"));
                fin.setMonto(rs.getDouble("monto"));
                fin.setDescripcion(rs.getString("descripcion"));
                
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return fin;
	}

	@Override
	public boolean exportarFinanzas(String nombreArchivo) {
		if (!nombreArchivo.toLowerCase().endsWith(".csv")) {
			int lastDot = nombreArchivo.lastIndexOf('.');
			if (lastDot > 0) {
				nombreArchivo = nombreArchivo.substring(0, lastDot) + ".csv";
			} else {
				nombreArchivo += ".csv";
			}
		}
		final String SEPARATOR = ",";
		
		List<TblFinanzas> lista = ListarFinanza();
		if (lista.isEmpty()) {
			
			System.out.println("Advertencia: No hay datos para exportar.");
		}
		
		try {
			BufferedWriter bw = new BufferedWriter(new FileWriter(nombreArchivo));
			
			bw.write("ID" + SEPARATOR + "Fecha" + SEPARATOR + "Tipo" + SEPARATOR + "Monto (S/)" + SEPARATOR + "Descripcion\n");
			
			for (TblFinanzas f : lista) {
				String escapedDesc = "\"" + f.getDescripcion().replace("\"", "\"\"") + "\"";
				String line = f.getIdmovimiento()+ SEPARATOR +
						f.getFecha() + SEPARATOR +
						f.getTipo() + SEPARATOR +
						f.getMonto() + SEPARATOR +
						escapedDesc;
				bw.write(line + "\n");		
			}
			
			bw.write("\n\nRESUMEN FINANCIERO\n");
			bw.write("TOTAL REGISTROS :" + SEPARATOR + lista.size() + "\n");
			bw.write("TOTAL INGRESOS :" + SEPARATOR + totalPorTipo("INGRESO") + "\n");
			bw.write("TOTAL EGRESOS :" + SEPARATOR + totalPorTipo("EGRESO") + "\n");
			bw.write("BALANCE" + SEPARATOR + balanceGeneral() + "\n");
			
			System.out.println("✅ Reporte CSV generado correctamente: " + nombreArchivo);
			
			bw.close();
			return true;
		} catch (IOException e) {
			// TODO Auto-generated catch block
			System.err.println("❌ Error de I/O al escribir el archivo: " + e.getMessage());
			e.printStackTrace();
			 return false;
			}
		}

	
	// Método auxiliar: Calcula el total de ingresos o egresos
		public double totalPorTipo(String tipo) {
		    List<TblFinanzas> lista = ListarFinanza();
		    return lista.stream()
		                .filter(f -> f.getTipo().equalsIgnoreCase(tipo))
		                .mapToDouble(TblFinanzas::getMonto)
		                .sum();
		}

		// Método auxiliar: Calcula el balance general
		public double balanceGeneral() {
		    return totalPorTipo("INGRESO") - totalPorTipo("EGRESO");
		}

		
		public String generarBoletaPDF(int idmovimiento, String rutaArchivo) {
		    TblFinanzas fin = buscarFinanza(idmovimiento);
		    if (fin == null) {
		        throw new RuntimeException("Movimiento financiero no encontrado: " + idmovimiento);
		    }

		    // Usar un tamaño de página personalizado muy estrecho (simulando un ticket)
		    // Anchura de ticket estándar (72mm = 204 puntos). Ajustaremos la altura automáticamente.
		    Rectangle pageSize = new Rectangle(204, 500);
		    Document document = new Document(pageSize, 10, 10, 5, 5); // Márgenes muy pequeños

		    try {
		        File file = new File(rutaArchivo);
		        file.getParentFile().mkdirs();
		        PdfWriter.getInstance(document, new FileOutputStream(file));
		        document.open();

		        // 1. FUENTES Y ESTILOS
		        // Usaremos fuentes más sencillas y pequeñas
		        BaseFont bf = BaseFont.createFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.EMBEDDED);
		        Font fontGrande = new Font(bf, 14, Font.BOLD);
		        Font fontSubtitulo = new Font(bf, 9, Font.BOLD);
		        Font fontNormal = new Font(bf, 9, Font.NORMAL);
		        Font fontEtiqueta = new Font(bf, 8, Font.NORMAL, BaseColor.DARK_GRAY);
		        Font fontSeparador = new Font(bf, 9, Font.NORMAL, BaseColor.GRAY);
		        
		        // 2. ENCABEZADO (NOMBRE DE LA EMPRESA/SISTEMA)
		        Paragraph empresa = new Paragraph("GESTIÓN DE TRANSPORTE", fontGrande);
		        empresa.setAlignment(Element.ALIGN_CENTER);
		        document.add(empresa);
		        
		        Paragraph tipoDoc = new Paragraph("--- RECIBO DE MOVIMIENTO ---", fontSeparador);
		        tipoDoc.setAlignment(Element.ALIGN_CENTER);
		        document.add(tipoDoc);
		        document.add(new Paragraph("\n"));

		        // 3. DETALLE DEL MOVIMIENTO (Diseño columna única, espaciado)
		        
		        // ID y Fecha
		        PdfPTable infoTable = new PdfPTable(2);
		        infoTable.setWidthPercentage(100);
		        infoTable.setWidths(new float[] { 3, 5 }); // Proporción de columnas
		        infoTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
		        infoTable.getDefaultCell().setPadding(3);
		        
		        infoTable.addCell(new Phrase("ID Recibo:", fontEtiqueta));
		        infoTable.addCell(new Phrase(String.valueOf(fin.getIdmovimiento()), fontNormal));
		        
		        infoTable.addCell(new Phrase("Fecha:", fontEtiqueta));
		        infoTable.addCell(new Phrase(fin.getFecha(), fontNormal));
		        
		        infoTable.addCell(new Phrase("Tipo:", fontEtiqueta));
		        infoTable.addCell(new Phrase(fin.getTipo(), fontNormal));
		        
		        document.add(infoTable);
		        
		        document.add(new Paragraph("\n"));
		        document.add(new Paragraph("==================================", fontSeparador));
		        
		        // 4. DESCRIPCIÓN Y MONTO (El total de la transacción)
		        
		        PdfPTable totalTable = new PdfPTable(2);
		        totalTable.setWidthPercentage(100);
		        totalTable.setWidths(new float[] { 5, 3 });
		        totalTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
		        totalTable.getDefaultCell().setPadding(3);
		        
		        // Fila de descripción
		        PdfPCell descCell = new PdfPCell(new Phrase("Descripción:", fontSubtitulo));
		        descCell.setBorder(Rectangle.NO_BORDER);
		        descCell.setColspan(2);
		        totalTable.addCell(descCell);
		        
		        PdfPCell descValueCell = new PdfPCell(new Phrase(fin.getDescripcion(), fontNormal));
		        descValueCell.setBorder(Rectangle.NO_BORDER);
		        descValueCell.setColspan(2);
		        descValueCell.setPaddingLeft(10);
		        totalTable.addCell(descValueCell);
		        
		        document.add(new Paragraph("\n"));

		        // Fila del monto total
		        PdfPCell totalEtiqueta = new PdfPCell(new Phrase("MONTO TOTAL:", fontSubtitulo));
		        totalEtiqueta.setBorder(Rectangle.NO_BORDER);
		        totalTable.addCell(totalEtiqueta);
		        
		        PdfPCell totalMonto = new PdfPCell(new Phrase("S/ " + String.format("%.2f", fin.getMonto()), fontGrande));
		        totalMonto.setBorder(Rectangle.NO_BORDER);
		        totalMonto.setHorizontalAlignment(Element.ALIGN_RIGHT);
		        totalTable.addCell(totalMonto);
		        
		        document.add(totalTable);

		        // 5. PIE DE PÁGINA
		        document.add(new Paragraph("\n==================================", fontSeparador));
		        
		        Paragraph gracias = new Paragraph("¡GRACIAS POR USAR NUESTRO SISTEMA!", 
		                new Font(bf, 9, Font.BOLD, BaseColor.DARK_GRAY));
		        gracias.setAlignment(Element.ALIGN_CENTER);
		        document.add(gracias);
		        
		        // Puedes añadir un código de barras simulado si lo necesitas, como el ejemplo :
		        // Barcode128 code128 = new Barcode128();
		        // code128.setCode("ID" + fin.getIdmovimiento());
		        // Image barcodeImage = code128.createImageWithBarcode(writer.getDirectContent(), BaseColor.BLACK, BaseColor.BLACK);
		        // barcodeImage.setAlignment(Element.ALIGN_CENTER);
		        // document.add(barcodeImage);

		        System.out.println("✅ Boleta PDF generada correctamente: " + rutaArchivo);
		        return rutaArchivo;
		    } catch (Exception e) {
		        e.printStackTrace();
		        throw new RuntimeException("Error al generar boleta PDF: " + e.getMessage(), e);
		    } finally {
		        if (document.isOpen()) {
		            document.close();
		        }
		    }
		}


		/**
		 * Método auxiliar para agregar filas a la tabla de datos.
		 */
		/*private void agregarFila(PdfPTable table, String etiqueta, String valor, Font fontLabel, Font fontValue) {
		    PdfPCell celda1 = new PdfPCell(new Paragraph(etiqueta, fontLabel));
		    celda1.setBorder(0);
		    table.addCell(celda1);

		    PdfPCell celda2 = new PdfPCell(new Paragraph(valor != null ? valor : "-", fontValue));
		    celda2.setBorder(0);
		    table.addCell(celda2);
		}*/

}
