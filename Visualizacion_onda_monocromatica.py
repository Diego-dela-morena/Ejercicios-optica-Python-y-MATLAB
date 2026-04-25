import numpy as np
import matplotlib.pyplot as plt
print("1- Ecuación simplificada E = A * sin(k * x)")
print("2- Ecuación completa en movimiento E = A * sin(k * x - omega * t)")
eleccion = int(input("Elija que tipo de ecuación desea usar (opción 1 o 2): "))
if eleccion == 1:
    final_x = float(input("Introduzca la longitud del eje x en micras: "))
    landa = float(input("Introduzca el valor de la longitud de onda de la fuente en nm: "))
    num_ondas = final_x / (landa / 1000)
    puntos_necesarios = int(num_ondas * 20)
    x = np.linspace(0, final_x, puntos_necesarios)
    A = float(input("Introduzca el valor de la amplitud de la onda: "))
    k = 2 * np.pi / (landa / 1000)
    E = A * np.sin(k * x)
    plt.plot(x,E)
    plt.show()
elif eleccion == 2:
    final_x = float(input("Introduzca la longitud del eje x en micras: "))
    landa = float(input("Introduzca el valor de la longitud de onda de la fuente en nm: "))
    num_ondas = final_x / (landa / 1000)
    puntos_necesarios = int(num_ondas * 20)
    x = np.linspace(0, final_x, puntos_necesarios)
    A = float(input("Introduzca el valor de la amplitud de la onda: "))
    k = 2 * np.pi / (landa / 1000)
    omega = float(input("Introduzca el valor de la frecuencia angular en rad/fs: "))
    plt.ion() # Activa el modo interactivo (animación)
    fig, ax = plt.subplots()
    line, = ax.plot(x, np.sin(k * x)) # Línea inicial

    plt.title("Onda monocromática en movimiento")
    plt.xlabel("Posición ($\mu m$)")
    plt.ylim(-(A+0.5), A+0.5) # Fijamos el eje Y para que no salte

    # Bucle de animación
    t = 0
    try:
        while True: # Bucle infinito (pulsa Ctrl+C en la terminal para parar)
            # Actualizamos la ecuación con el nuevo tiempo 't'
            E = A * np.sin(k * x - omega * t)
            
            # Actualizamos la gráfica
            line.set_ydata(E)
            
            # Pausa breve para que el ojo lo vea y avanzamos el tiempo
            plt.pause(0.05)
            t += 0.05 # Paso de tiempo
    except KeyboardInterrupt:
        print("Animación detenida.")
else:
    print(f"Tu elección '{eleccion}' no se encuentra entre las opciones del menú.")