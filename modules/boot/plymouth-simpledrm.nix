# Let Plymouth draw on the firmware framebuffer, for hosts that load no GPU
# driver in the initrd (headless hosts, VMs). GPU hosts should not import this.
_: {
  boot.kernelParams = ["plymouth.use-simpledrm"];
}
