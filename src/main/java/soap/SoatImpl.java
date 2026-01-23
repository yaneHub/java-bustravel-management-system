package soap;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mysql.cj.xdevapi.PreparableStatement;

import conexionBD.ConectarBD;

public class SoatImpl implements ISoat{

	@Override
	public Soat consultarPorPlaca(String placa) {
		String sql = "select * from soat where placa=?";
		Soat soat = null;
		try {
			PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql);
			ps.setString(1, placa);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				soat = new Soat(
						rs.getInt("idSoat"),
						rs.getString("placa"),
						rs.getString("tipoSoat"),
						rs.getDouble("precio"),
						rs.getDate("fechaEmision").toLocalDate(),
						rs.getDate("fechaVencimiento").toLocalDate(),
						rs.getString("estado")
						);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return soat;
	}

	@Override
	public double cotizar(String tipoSoat) {
		double precioBase = 200.0;
		if (tipoSoat.equalsIgnoreCase("Vial")) 
	        precioBase = 250.0;
	    return precioBase;
	}

	@Override
	public void emitir(Soat soat) {
		String sql = "insert into soat (placa, tipoSoat, precio, fechaEmision, fechaVencimiento, estado) values (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setString(1, soat.getPlaca());
            ps.setString(2, soat.getTipoSoat());
            ps.setDouble(3, soat.getPrecio());
            ps.setDate(4, Date.valueOf(soat.getFechaEmision()));
            ps.setDate(5, Date.valueOf(soat.getFechaVencimiento()));
            ps.setString(6, soat.getEstado());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
	}

	@Override
	public Soat obtenerPorId(int id) {
		String sql = "select * from soat where idSoat=?";
        Soat soat = null;
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                soat = new Soat(
                        rs.getInt("idSoat"),
                        rs.getString("placa"),
                        rs.getString("tipoSoat"),
                        rs.getDouble("precio"),
                        rs.getDate("fechaEmision").toLocalDate(),
                        rs.getDate("fechaVencimiento").toLocalDate(),
                        rs.getString("estado")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return soat;
	}

	@Override
	public List<Soat> listar() {
		List<Soat> lista = new ArrayList();
        String sql = "select * from soat";
        try (PreparedStatement ps = ConectarBD.getConexion().prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(new Soat(
                    rs.getInt("idSoat"),
                    rs.getString("placa"),
                    rs.getString("tipoSoat"),
                    rs.getDouble("precio"),
                    rs.getDate("fechaEmision").toLocalDate(),
                    rs.getDate("fechaVencimiento").toLocalDate(),
                    rs.getString("estado")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

	@Override
	public List<Soat> listarSoapXvehiculo() {
		// TODO Auto-generated method stub
		return null;
	}
}