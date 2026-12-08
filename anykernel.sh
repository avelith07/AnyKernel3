### AnyKernel3 Script
## osm0sis @ xda-developers

### AnyKernel setup
properties() { '
kernel.string=RM6785 Kernel by avelith07
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=MT6785
device.name2=RM6785
device.name3=nemo
device.name4=RMX2001
device.name5=RMX2001L1
device.name6=RMX2002
device.name7=RMX2002L1
device.name8=RMX2003
device.name9=RMX2003L1
device.name10=RMX2005
device.name11=RMX2005L1
device.name12=RMX2151
device.name13=RMX2151L1
device.name14=RMX2153
device.name15=RMX2153L1
device.name16=RMX2155
device.name17=RMX2155L1
device.name18=RMX2163
device.name19=RMX2163L1
device.name20=RMX2161
device.name21=RMX2161L1
device.name22=RMX2156
device.name23=RMX2156L1
supported.versions=17
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
BLOCK=boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=0;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install
split_boot;   # split boot image
flash_boot;   # repack with new kernel, flash it back

### End boot install
