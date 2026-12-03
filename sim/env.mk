# Linux VMware + IIC-OSIC-TOOLS configuration
VM_SSH_HOST  ?= hrexz@192.168.1.6
VM_SHARE_DIR ?= /mnt/hgfs/vlsi-1
VM_WORK_DIR  ?= /home/hrexz/vlsi_work/vlsi-1
IIC_IMAGE    ?= hpretl/iic-osic-tools:latest
PDK          ?= sky130A
PDK_ROOT     ?= /foss/pdks
