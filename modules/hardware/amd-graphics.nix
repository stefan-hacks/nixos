# AMD GPU (iGPU and dGPU): Mesa, early KMS and OpenCL.
{lib, ...}: {
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    amdgpu = {
      initrd.enable = true; # early KMS, so Plymouth can draw the LUKS prompt
      opencl.enable = true; # ROCm OpenCL ICD
    };
  };
}
