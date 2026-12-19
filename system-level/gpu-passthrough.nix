# GPU passthrough support for QEMU/KVM VMs.
# Enables IOMMU and VFIO so PCI devices (e.g., GPUs) can be passed to guests.
#
# Note: This host (HP EliteBook 840 G8, Tiger Lake) has an Intel iGPU only.
# Full iGPU passthrough is impractical on a single-GPU laptop because the host
# loses its display. For testing Rikka in a VM, VirGL (software/virtual GPU
# with host OpenGL acceleration) is the recommended approach. This module
# remains ready for future dedicated-GPU passthrough.
{
  lib,
  config,
  ...
}: {
  # Enable Intel IOMMU in the kernel.
  boot.kernelParams = [
    "intel_iommu=on"
    "iommu=pt"
    # Attempt to enable Intel GVT-g (GPU virtualisation). Supported on some
    # platforms (Skylake–Coffee Lake). Tiger Lake support is limited/nonexistent,
    # but the parameter is harmless.
    "i915.enable_gvt=1"
  ];

  # Load VFIO drivers early so PCI devices can be bound to vfio-pci.
  boot.kernelModules = ["vfio" "vfio_iommu_type1" "vfio_pci"];

  # Ensure IOMMU is enabled in the initrd as well.
  boot.initrd.kernelModules = ["vfio" "vfio_iommu_type1" "vfio_pci"];

  # Verify IOMMU is active after rebuild/reboot:
  #   dmesg | grep -e DMAR -e IOMMU
  # List IOMMU groups:
  #   find /sys/kernel/iommu_groups/ -type l | sort -V
}
