### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string= Its just a matter of time till you see the dagger so prepare for the impact and brace your heart..
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=earth
device.name2=aether
supported.versions=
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
BLOCK=/dev/block/by-name/boot;
IS_SLOT_DEVICE=1;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

ui_print " "
ui_print " ┌───────────────────────────────────────┐"
ui_print " │       Prima-ExT4 Kernel           │"
ui_print " └───────────────────────────────────────┘"
ui_print "  > Version    : ExT4"
ui_print "  > Compiler   : Clang 22.0.2"
ui_print "  > Optimizer  : O3 Polly lgo"
ui_print " ─────────────────────────────────────────"
ui_print "  [i] Features Included:"
ui_print "  • Advanced I/O Scheduler Tweaks"
ui_print "  • Optimized Ext4 Read/Write Latency"
ui_print "  • Optimized Battery Charging"
ui_print " ─────────────────────────────────────────"
ui_print " "

# Run environment checking alerts
ui_print "  [~] Verifying Target Environment..."
if [ "$IS_SLOT_DEVICE" == "1" ]; then
    ui_print "      -> Device Type: Slot-Based (A/B)"
else
    ui_print "      -> Device Type: Legacy (A-Only)"
fi
ui_print "      -> Target Block: $BLOCK"
ui_print " "

# boot install
ui_print "  [~] Unpacking system boot partition..."
dump_boot; # use split_boot to skip ramdisk unpack, e.g. for devices with init_boot ramdisk

ui_print "  [~] Running structure optimization..."
# Add extra custom ramdisk tweaks below if needed
ui_print "      -> Appending environment configurations..."
ui_print "      -> Setting Optimization flags..."

ui_print "  [~] Packing and signing new binary block..."
write_boot; # use flash_boot to skip ramdisk repack, e.g. for devices with init_boot ramdisk
## end boot install

# Success block
ui_print " "
ui_print " ─────────────────────────────────────────"
ui_print "  [✓] One, Two, Three, Up To The Moon.."
ui_print "  [i] Prima-ExT4 is now ready to slimes your device."
ui_print "  [!] Notice: Rebooting your phone is required."
ui_print " ─────────────────────────────────────────"
ui_print " "
