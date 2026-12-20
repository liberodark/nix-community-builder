{
  config,
  lib,
  pkgs,
  ...
}:

let
  isRiscv64 = pkgs.stdenv.hostPlatform.isRiscV64;
  isBuild01 = config.networking.hostName == "build01";
  sshJamie = "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIGAcZNQTgVUK/JRWww3WS+utcsuwHpTcOVSBvqWC/rQZAAAABHNzaDo= jamie.magee@gmail.com";
  sshImincik = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCes7p4B65EyGXS3i5RqtD2gw2P1GPkSNnYDnAND2CcweGzZUh+464MG/ZUtveJjH+rGf/uiQ2WHe0mCmZhTUtzlEhDqFcn3xnInGAbDMGIc46xMrf6sNXzEqeTWn2HfS6vUZwHQgwMNghhnm24fSXhDNmT4i/UzAJl3BGGoYrVy1uEySBg+JzxS/IIdk52ukwczPX0cj7oRZFAEZ09labK/TdGNod6appmXVAXXCMVTnnxTkrAbFE8BERoAb8e9w5Jt1J2ilOmP5jHQTzwqh0O0Utt9uXYLodRz59X8hNoIBAwoVUe3+/cGDgU40nTXnNeSes/DY0/ciBx0eOtOQK05PEgL4kp+0mhMQjDlle0mNqr3QiNgPxXMT7Vv5m+QF+LpHDJTlbAbhXpdNzDfjuwNJFjtCxeaJd+gwzuDW0WttrqqtcZOIjH2tKkCf0E3/bDGntRz2VI7j574wBDq11BvjPwmwtz1ke8iiwL0Dd8cCNEKfrRfGNIq2umnHyI+z5Q6+1Ta1e2nCic3s91/8AzBxOecKAPcjm+N3A5ulNXjiVg/o7Xf0bW5ay1tWgRm5T6v7DWLw0v7yFqWH4ZiBi1l4zVmLKAdhc3eE8n/V9FWbxEKEy1ggnpUWWFKRNi4/KM1Yrir4X7x4SfUDrv/eDRpz+1emJHCoG5GjEHACo5Rw==";
  sshPhanirithvij = [
    "sk-ecdsa-sha2-nistp256@openssh.com AAAAInNrLWVjZHNhLXNoYTItbmlzdHAyNTZAb3BlbnNzaC5jb20AAAAIbmlzdHAyNTYAAABBBDj6+l5q5l9ZM8RKSCuXZAzLCjYb0aWNogbX55XZhQyAHw8ikaiwH+RyImX6tab032w09httHChZoYTzN5N0u+kAAAAEc3NoOg=="
    "sk-ecdsa-sha2-nistp256@openssh.com AAAAInNrLWVjZHNhLXNoYTItbmlzdHAyNTZAb3BlbnNzaC5jb20AAAAIbmlzdHAyNTYAAABBBB1KDpG9qf4uK8/hXiuetxYYmvkUYRtZ8tAvA4LafNgZEQaP5ZumDFBn6mHTarGhyoAYpgysOp9lIg5OjmwX4rYAAAAEc3NoOg=="
  ];
  sshJulm = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAC1q2wHyOKumrw8O5pEFavZXeXf3P5332jGGB3EuXAb";
  sshEljamm = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID8UxRGGl5Yty1zj41vNr1o8SDLUGrXHoRqx6RxuUnU9";
in
{
  users = {
    mutableUsers = false;

    groups = {
      gaetan = { };
      liberodark = { };
      nix = { };
    }
    // lib.optionalAttrs isRiscv64 {
      jamie = { };
    }
    // lib.optionalAttrs isBuild01 {
      imincik = { };
      phanirithvij = { };
      julm = { };
      eljamm = { };
    };

    users =
      let
        sshGaetan = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJfOUACs5oAn4Hyt6uMM5e/Xux0/5ODvSeg5zOy4MY1b gaetan@glepage.com";
        sshLiberodark = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGQ5hBVVKK72ZX+n+BVnPocx+AG5u6ht8bM++G1lhufp liberodark@gmail.com";
      in
      {
        root.openssh.authorizedKeys.keys = [
          sshLiberodark
        ];

        gaetan = {
          isNormalUser = true;
          group = "gaetan";
          extraGroups = [
            "wheel"
          ];
          shell = config.programs.fish.package;
          hashedPassword = "$y$j9T$DcNh44UsDFjthtH7vjQE9/$Nk4ey9oblVpiFwT0zWVgkZdh/WAmR1Kuqz58HwnbBj2";
          openssh.authorizedKeys.keys = [
            sshGaetan
          ];
        };

        liberodark = {
          isNormalUser = true;
          group = "liberodark";
          extraGroups = [
            "wheel"
          ];
          shell = config.programs.fish.package;
          hashedPassword = "$y$j9T$gQHte4ikw3QE8BJp7tx6Z.$HT3Y8fNEMqnQmfWLZr5PH9vyneRHagC8krIYdBNMp47";
          openssh.authorizedKeys.keys = [
            sshLiberodark
          ];
        };

        nix = {
          isNormalUser = true;
          group = "nix";
          hashedPassword = "$y$j9T$qSCWsp8ENdqyQRtWMUh1b0$Pqa4Er3BFIJpgdqXq7V2QnQNZEFErgb0uytctBkz6h4";
          openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKzs9dyvO7JspwAUSQFirPrAASMwx7AysVy/2eBTDxgD hydra-queue-runner@node-a"
          ];
        };
      }
      // lib.optionalAttrs isRiscv64 {
        jamie = {
          isNormalUser = true;
          group = "jamie";
          shell = config.programs.fish.package;
          hashedPassword = "$y$j9T$QF7FIOV/CjU68G02pZvH0.$lk67kBcsLULlZ14bkiU2Cyz9tK2cxEal5eaW7kFa4U2";
          openssh.authorizedKeys.keys = [
            sshJamie
          ];
        };
      }
      // lib.optionalAttrs isBuild01 {
        imincik = {
          isNormalUser = true;
          group = "imincik";
          shell = config.programs.fish.package;
          openssh.authorizedKeys.keys = [
            sshImincik
          ];
        };

        phanirithvij = {
          isNormalUser = true;
          group = "phanirithvij";
          shell = config.programs.fish.package;
          openssh.authorizedKeys.keys = sshPhanirithvij;
        };

        julm = {
          isNormalUser = true;
          group = "julm";
          shell = config.programs.fish.package;
          openssh.authorizedKeys.keys = [
            sshJulm
          ];
        };

        eljamm = {
          isNormalUser = true;
          group = "eljamm";
          shell = config.programs.fish.package;
          openssh.authorizedKeys.keys = [
            sshEljamm
          ];
        };
      };
  };

}
