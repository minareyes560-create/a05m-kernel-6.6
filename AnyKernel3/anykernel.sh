# AnyKernel3 Ramdisk Mod Script
# osm0sis @ xda-developers

# Definición de propiedades para AnyKernel3
properties() { '
kernel.string=Kernel Personalizado A05 - Eros Tool
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuntagged=0
device.name1=a05
device.name2=a05m
device.name3=SM-A055M
device.name4=a05mxx
supported.versions=
supported.patchlevels=
'; }

# Configuración de partición para Samsung A05 (confirmada mmcblk0p35)
block=/dev/block/mmcblk0p35;
is_slot_device=0;
ramdisk_compression=auto;
patch_vbmeta_flag=0;

# Cargar funciones base de AnyKernel
. tools/ak3-core.sh;

# Inicio del proceso de instalación seguro
ui_print "Iniciando instalación del Kernel Personalizado para Samsung A05...";

# Extraer solo el kernel sin intentar desempaquetar ramdisk (Header v4)
split_boot;

# Escribir el nuevo kernel en la partición de arranque
ui_print "Flasheando el nuevo kernel en mmcblk0p35...";
flash_boot;

ui_print "¡Instalación completada con éxito!";
