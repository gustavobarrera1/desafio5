# Desafio 4

# Actividad: 1

ls /bin

# Actividad 2

ls /tmp

# Actividad 3

ls -r /etc/ | grep '^t'

# Actividad 4 

ls /dev/ | grep '^tty..$'

# Actividad 5 

ls /dev/ | grep '^tty' | grep '[1-4]$'

# Actividad 6 

ls /dev/ | grep '^t' | grep 'S1$' ### No veo ninguno que termine con "C1", por ello cambié la consigna a "S1"

# Actividad 7

ls / -a 

# Actividad 8

ls /etc/ | grep '^t' --invert-match

# Actividad 9

ls -R /usr/

# Actividad 10

cd /tmp/ && mkdir prueba

# Actividad 11

pwd

# Actividad 12

date 

# Actividad 13

cd

# Actividad 14

pwd

# Actividad 15

cd && ls -ai

# Actividad 16

rm -rf prueba/*

# Actividad 17

mkdir -p prueba/dir1/ prueba/dir2/ prueba/dir3/ prueba/dir1/dir11/ prueba/dir3/dir31/ prueba/dir3/dir31/dir311/ prueba/dir3/dir31/dir312/
ls -l -R

# Actividad 18

cp /etc/hostname prueba/mensaje.txt
ls prueba/

# Actividad 19

cp mensaje.txt dir1/
cp mensaje.txt dir2/
cp mensaje.txt dir3/

# Actividad 20

cp mensaje.txt -t dir1/ && cp mensaje.txt -t dir2/ && cp mensaje.txt -t dir3/

# Actividad 21

cp /etc/rcS.d/* prueba/dir3/dir31/

# Actividad 22

ls /bin | grep -E '^.a..$' | while read archivo; do cp /bin/"$archivo" /root/prueba/dir3/dir31/dir311/; done

# Actividad 23

 cp -R /home/app/* prueba/dir1/dir11/

# Actividad 24

mv prueba/dir3/dir31/ prueba/dir2/

# Actividad 25

ls -aR /home/

# Actividad 26

mv prueba/dir3/mensaje.txt prueba/dir3/.mensaje.txt
ls prueba/dir3/

# Actividad 27

rm -rd prueba/dir1/

# Actividad 28 #Acá cambié los filtros porque no encontra casi datos para hacer la prueba, tomo la carpeta /bin y filtro que empiece por t y finalice desde la letra A hasta la T.

ls /bin | grep '^t' | grep '[a-t]$' | while read archivo; do cp /bin/"$archivo" /root/prueba/dir2/dir31/dir312/; done
ls /root/prueba/dir2/dir31/dir312/

# Actividad 29

ls /bin | grep '...q[^b]$' | while read archivo; do rm /root/prueba/dir2/dir31/dir312/"$archivo"; done

# Actividad 30

mv prueba/dir2/dir31/dir312/ prueba/dir3/

# Actividad 31

mkdir prueba/dir1/
ln -s /root/prueba/dir1/ /root/prueba/dir3/

# Actividad 32

cd /root/prueba/dir3/dir1/
mkdir nuevo1/

# Actividad 33

ls /bin | grep '^u' | while read archivo; do cp /bin/"$archivo" /root/prueba/dir3/dir1/nuevo1/; done

# Actividad 34

cd /root/prueba/dir3/
touch fich1
ln fich1 /root/prueba/dir1/enlace
ln fich1 /root/prueba/dir2/enlace

# Actividad 35

rm fich1 
cp /root/prueba/dir1/enlace /root/prueba/dir3/


# Actividad 36

ln -s /root/prueba/dir2/enlace /root/prueba/dir1/enlafich1

# Actividad 37

cp /root/prueba/dir3/dir1/enlafich1 /root/prueba/dir2/dir31/dir311/

# Actividad 38

wc -l /root/prueba/dir2/dir31/dir311/enlafich1

# Actividad 39

rm /root/prueba/dir2/enlace

# Actividad 40

rm -rd prueba/*

# Actividad 41

mkdir dir3/
mkdir dir2/
ls -l

# Actividad 42

chmod a-w dir2/

# Actividad 43

chmod 551 dir2/

# Actividad 44

Permisos del dir2/ | dr-xr-x--x

# Actividad 45

mkdir dir2/dir2l

# Actividad 46

chmod +w dir2/

# Actividad 47

umask 0022
archivo : 644
directorio : 755

# Actividad 48

cd prueba/dir3/ 
pwd

# Actividad 49

Permisos del dir3/ | drwxr-xr-x

# Actividad 50

reboot

# Actividad 51

mkdir dira/ dirb/ dirc/ dird

# Actividad 52 #Validamos ejecutando chmod 755 a cualquiera y debemos tener los mismos permisos que las otras carpetas.

ls -l
chmod 755 dira/
ls -l

# Actividad 53

touch fich1
chmod 333 fich1
rm fich1

# Actividad 54 #Acá no entendi pero googlee y de paso según se refiere a quitar permisos de ejecución (x).

chmod a=rw prueba/dir2

# Actividad 55

mkdir carpeta1 carpeta2

chmod 700 carpeta1
cd carpeta1/
touch fich1 
touch fich2
chmod a+rw fich1 #fich2 ya tiene los permisos solicitados.

chmod 750 carpeta2
cd carpeta2/
touch fich1
touch fich2
chmod 660 fich1
chmod 640 fich2

# Actividad 56

#"bash: cd: carpeta1/: Permission denied"
#"bash: cd: carpeta2/: Permission denied"
No puedo ni siquiera acceder a las carpeta1/carpeta2, porque cree todo con el usuario root, aunque mueva la carpeta el usuario en este caso ubuntu ni siquiera esta en el grupo del usuario root. Aclaro por las dudas que estos comandos se estan ejecutando en un contenedor docker con ubuntu.

# Actividad 57 #De ahora en adelante voy a utilizar el usuario "ubuntu" para no tener problemas de limitantes al probar permisos de directorios y/o archivos.

pwd
#/home/ubuntu
mkdir correo fuentes

# Actividad 58

cd fuentes/
mkdir dir1 dir2 dir3

# Actividad 59

mkdir ../correo/menus

# Actividad 60

ls /home/ubuntu/fuentes/ | grep -v '1$' | while read archivo; do rm -d /home/ubuntu/fuentes/"$archivo"; done

# Actividad 61 #En mi caso no existe, por lo cual para probarlo ejecute lo inverso al comando solicitado también.

ls -l /dev | grep 'tty2'
#ls -l /dev | grep -v 'tty2'

# Actividad 62 #No funciona grep porque esta filtrando desde las tt* desde los permisos

ls -l /dev/tt* 

# Actividad 63

ls -l /usr/bin | grep '^-'

# Actividad 64

ls -l / | grep '^d'

# Actividad 65

ls -l / | grep 'root'

# Actividad 66

ls /usr/include/*.h

# Actividad 67

ls /bin | grep '^ls'

# Actividad 68

find / -user ubuntu -ls 2>/dev/null

# Actividad 69 #Acceso desde usuario root para tener permisos en /home

mkdir uno/
chmod 330 uno/

# Actividad 70 

cd /home/uno
mkdir uno1
chmod 702 uno1/

# Actividad 71

#
# No entendi, revisar


# Actividad 72
who
# Revisar los datos del usuario para enviarselo /dev/pts/x
cat > /dev/pts/2 <<'EOF'
Hola, esto es un mensaje de prueba desde la terminal al usuario secundario.
EOF

# Actividad 73

touch archivovacio.txt
ls -l

# Actividad 74 #En mi caso no existe dicho archivo.

cat /etc/motd

# Actividad 75

who | grep "gustavo" | sort -k4 > persona.txt

# Actividad 76

mkdir carpeta
chmod -r carpeta/
find ~ -type d > carpeta/direc.txt
cat carpeta/direc.txt

# Actividad 77

find ~ -type d > direc.txt 2> mal.txt
cat carpeta/mal.txt

# Actividad 78

find /etc -type f >> direc.txt

# Actividad 79 #En mi caso no habia nada que tenga "ai", dejo uno que me sirvio para probarlo

ls /root/prueba/ | grep "ai" >> nuevalista.txt 2>> malos.txt
#ls /root/prueba/ | grep "dir" >> nuevalista.txt 2>> malos.txt

# Actividad 80

(time who) 2>&1

# Actividad 81

ps -u root -f

# Actividad 82

ps -e -o pid,tty,cmd | grep "?" > proceso.txt

# Actividad 83

date >> proceso.txt
pwd >> proceso.txt

# Actividad 84

ps -eo user | sort | uniq -c | sort -nr

# Actividad 85

ps -ef

# Actividad 86

ps -f

# Actividad 87 #Supongo que se refiere a hacer un conteo

cat /etc/passwd | wc -l

# Actividad 88

grep "/bash$" /etc/passwd | wc -l

# Actividad 89

who | wc -l

# Actividad 90

echo Laura >> archivoeles.txt && echo largo >> archivoeles.txt
grep "^[Ll]" archivoeles.txt

# Actividad 91

wc -l archivoeles.txt

# Actividad 92

cut -d: -f1 /etc/passwd

# Actividad 93

cut -d: -f1,7 /etc/passwd

# Actividad 94

touch -t 202509101230 archivoeles.txt

# Actividad 95

touch archivo.txt
md5sum archivo.txt

# Actividad 96

md5sum archivo.txt > firma.md5
echo modificado >> archivo.txt
md5sum -c firma.md5

# Actividad 97

df -h

# Actividad 98

ps -eo pid,user,comm,%cpu --sort=-%cpu | head -n 2

# Actividad 99

ps -ef | grep bash

# Actividad 100

ps -e -o comm | grep "^k" | wc -l

