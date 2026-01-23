package util;

import model.TblFinanzas;

public class ProcesoFinanciero implements Runnable{

	 private TblFinanzas finanza;

	    public ProcesoFinanciero(TblFinanzas finanza) {
	        this.finanza = finanza;
	    }
	    
	@Override
	public void run() {
		 System.out.println("🔄 Procesando transacción en paralelo: " + finanza.getDescripcion());
	        try {
	            Thread.sleep(2500);
	            System.out.println("✅ Proceso finalizado: " + finanza.getTipo() + " de " + finanza.getMonto());
	        } catch (InterruptedException e) {
	            e.printStackTrace();
	        }
		
	}

}
