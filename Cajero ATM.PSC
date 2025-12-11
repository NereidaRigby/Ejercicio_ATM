Algoritmo SistemaBancarioATM
	
    Definir tipoMoneda, montoSolicitado, pos, totalBilletes, pendiente Como Entero
    Definir fallo Como Logico
	
    Dimension listaCordoba[6]
	listaCordoba[1] <- 1000
    listaCordoba[2] <- 500
    listaCordoba[3] <- 200
    listaCordoba[4] <- 100
    listaCordoba[5] <- 20
    listaCordoba[6] <- 1
    Dimension listaDolar[5]
	listaDolar[1] <- 100
    listaDolar[2] <- 50
    listaDolar[3] <- 20
    listaDolar[4] <- 10
    listaDolar[5] <- 1
    
	
    Repetir
		
        Limpiar Pantalla
        Escribir "*********** ATM INTERNACIONAL ***********"
        Escribir "1) Córdobas"
        Escribir "2) Dólares"
        Escribir "3) Finalizar"
        Escribir "Seleccione una opción: " Sin Saltar
        Leer tipoMoneda
		
        Si tipoMoneda = 1 O tipoMoneda = 2 Entonces
			
            Escribir ""
            Escribir "Digite la cantidad a retirar: " Sin Saltar
            Leer montoSolicitado
			
            fallo <- Falso     
     
            Si montoSolicitado <= 0 Entonces
                fallo <- Verdadero
                Escribir "ERROR: Solo se permiten valores positivos."
            FinSi
			
         
            Si tipoMoneda = 1 Y (montoSolicitado MOD 10 <> 0) Entonces
                fallo <- Verdadero
                Escribir "ERROR: El monto en Córdobas debe ser múltiplo de 10."
            FinSi
			
				Si No fallo Entonces
					
					pendiente <- montoSolicitado
					Escribir ""
					Escribir ">> Distribución de billetes entregados <<"
					Si tipoMoneda = 1 Entonces
						Para pos <- 1 Hasta 6 Hacer
							totalBilletes <- trunc(pendiente / listaCordoba[pos])
							Si totalBilletes > 0 Entonces
								Escribir totalBilletes, " billete(s) de C$", listaCordoba[pos]
								pendiente <- pendiente MOD listaCordoba[pos]
							FinSi
						FinPara
					Sino
						Para pos <- 1 Hasta 5 Hacer
							totalBilletes <- trunc(pendiente / listaDolar[pos])
							Si totalBilletes > 0 Entonces
								Escribir totalBilletes, " billete(s) de $", listaDolar[pos]
								pendiente <- pendiente MOD listaDolar[pos]
							FinSi
						FinPara
					FinSi
					
				FinSi
				
				Escribir ""
				Escribir "Pulse una tecla para regresar al menú..."
				Esperar Tecla
				
				Si tipoMoneda = 3 Entonces
					Escribir ">> Sesión finalizada. Gracias por usar el ATM. <<"
				Sino
					Escribir "Opción no válida."
					Esperar Tecla
				FinSi
			FinSi
		Hasta Que tipoMoneda = 3

FinAlgoritmo