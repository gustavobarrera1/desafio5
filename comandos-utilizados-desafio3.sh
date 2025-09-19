# PARTE I
# Actividad: 1

touch provincias.txt
cat provincias.txt

# Actividad 2

echo -e "Buenos Aires\nMendoza" > provincias.txt
cat provincias.txt

# Actividad 3

ls /dev/ | grep tty*

# Actividad 4

mkdir -p formacion/ventas/personal/clientes

# Actividad 5

touch mayo.txt | echo mayo > mayo.txt && touch mayo.txt | echo junio > junio.txt && touch junio.txt | echo julio > julio.txt
cat mayo.txt
cat junio.txt
cat julio.txt

# Actividad 6

ls formacion/ventas/
cp formacion/ventas/*.txt formacion/ventas/personal/clientes/
ls formacion/ventas/personal/clientes

# Actividad 7

cd formacion/
rm -rd ventas/

# Actividad 8

mkdir clientes
mv clientes/ clientes_2022/

# PARTE II
# Actividad 1

groupadd administradores
groupadd desarrolladores
cat /etc/group | tail -n2

# Actividad 2

useradd app -m -g desarrolladores
useradd web -m -g desarrolladores
cat /etc/passwd | tail -n2

# Actividad 3

su web
bash
cd 
touch administracion.txt
chmod +rw administracion.txt
ls -l

# Actividad 4

su app
bash
cd
touch archivo1.txt archivo2.txt archivo3.txt
ls -l

# Actividad 5 #Ya era parte del grupo desarrolladores, lo cambie a administradores para el ejemplo.

chgrp administradores archivo2.txt
ls -l

# Actividad 6 #Vemos que el usuario propietario es el id 1001

userdel app
ls -l

# Actividad 7

touch Lista_Precios.txt
ls -l Lista_Precios.txt
chown steve:steve /home/steve/Lista_Precios.txt
chmod 600 /home/steve/Lista_Precios.txt
ls -l Lista_Precios.txt
