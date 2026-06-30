	Proceso CajeroAutomatico
		
		Definir opcion Como Entero
		Definir saldo Como Real
		
		saldo <- 1000
		
		Repetir
			
			Escribir "=============================="
			Escribir "      CAJERO AUTOMÁTICO"
			Escribir "=============================="
			Escribir "1. Consultar saldo"
			Escribir "2. Depositar dinero"
			Escribir "3. Retirar dinero"
			Escribir "0. Salir"
			Escribir "Seleccione una opción: "
			Leer opcion
			
			Segun opcion Hacer
				
				1:
					ConsultarSaldo(saldo)
					
				2:
					saldo <- Depositar(saldo)
					
				3:
					saldo <- Retirar(saldo)
					
				0:
					Escribir "Gracias por utilizar el cajero."
					
				De Otro Modo:
					Escribir "Opción no válida."
					
			FinSegun
			
		Hasta Que opcion = 0
		
FinProceso


SubProceso ConsultarSaldo(saldo)
    Escribir "Su saldo actual es: $", saldo
FinSubProceso


Funcion nuevoSaldo <- Depositar(saldo)
	
    Definir monto, nuevoSaldo Como Real
	
    Escribir "Ingrese el monto a depositar:"
    Leer monto
	
    Si monto > 0 Entonces
        nuevoSaldo <- saldo + monto
        Escribir "Depósito realizado con éxito."
        Escribir "Nuevo saldo: $", nuevoSaldo
    Sino
        Escribir "Error: el monto debe ser mayor que cero."
        nuevoSaldo <- saldo
    FinSi
	
FinFuncion


Funcion nuevoSaldo <- Retirar(saldo)
	
    Definir monto, nuevoSaldo Como Real
	
    Escribir "Ingrese el monto a retirar:"
    Leer monto
	
    Si monto <= 0 Entonces
        Escribir "Error: el monto debe ser mayor que cero."
        nuevoSaldo <- saldo
    Sino
        Si monto <= saldo Entonces
            nuevoSaldo <- saldo - monto
            Escribir "Retiro realizado con éxito."
            Escribir "Nuevo saldo: $", nuevoSaldo
        Sino
            Escribir "Error: saldo insuficiente."
            nuevoSaldo <- saldo
        FinSi
    FinSi
	
FinFuncion
