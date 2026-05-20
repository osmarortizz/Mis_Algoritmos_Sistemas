Algoritmo descuento_compra
		// Definir variables
		Definir montoCompra, porcentajeDescuento, montoDescuento, montoFinal Como Real
		Definir MINIMO_COMPRA, TOPE_DESCUENTO Como Real
		
		// Inicializar restricciones (Constantes)
		MINIMO_COMPRA <- 100      // Compra mínima para recibir descuento
		porcentajeDescuento <- 15 // 15% de descuento
		TOPE_DESCUENTO <- 50      // Lo máximo que se puede descontar
		
		// Leer datos de entrada
		Escribir "Por favor, ingrese el monto total de la compra:"
		Leer montoCompra
		
		// Restricción 1: Validar que el monto sea un número válido y positivo
		Si montoCompra <= 0 Entonces
			Escribir "Error: El monto de la compra debe ser mayor a cero."
		Sino
			// Restricción 2: Validar si aplica para el descuento por monto mínimo
			Si montoCompra >= MINIMO_COMPRA Entonces
				
				// Calcular el descuento inicial
				montoDescuento <- montoCompra * (porcentajeDescuento / 100)
				
				// Restricción 3: Aplicar el tope máximo de descuento
				Si montoDescuento > TOPE_DESCUENTO Entonces
					montoDescuento <- TOPE_DESCUENTO
					Escribir "Se ha aplicado el tope máximo de descuento permitido: $", TOPE_DESCUENTO
				FinSi
				
				Escribir "¡Felicidades! Aplica para un descuento del ", porcentajeDescuento, "%."
				
			Sino
				// Si no cumple el mínimo, el descuento es cero
				montoDescuento <- 0
				Escribir "No se alcanzó el monto mínimo de $", MINIMO_COMPRA, " para el descuento."
			FinSi
			
			// Calcular el total final a pagar
			montoFinal <- montoCompra - montoDescuento
			
			// Mostrar resultados
			Escribir "---------------------------------------------"
			Escribir "Resumen de la compra:"
			Escribir "Monto original: $", montoCompra
			Escribir "Descuento aplicado: $", montoDescuento
			Escribir "Total a pagar: $", montoFinal
			Escribir "---------------------------------------------"
			
		FinSi
FinAlgoritmo
