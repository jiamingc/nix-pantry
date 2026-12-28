{
  description = "Collection of stuff for NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";
    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    search-router = {
      url = "github:jiamingc/search-router";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    {
      nixosModules = {
        default = (import ./nixosModules/default) { inherit inputs; };
        flavors = {
          basic = (import ./nixosModules/flavors/basic) { inherit inputs; };
          workstation = (import ./nixosModules/flavors/workstation) { inherit inputs; };
          laptop = (import ./nixosModules/flavors/laptop) { inherit inputs; };
          microvm = (import ./nixosModules/flavors/microvm) { inherit inputs; };
          server = (import ./nixosModules/flavors/server) { inherit inputs; };
          oci = (import ./nixosModules/flavors/oci) { inherit inputs; };
          gce = (import ./nixosModules/flavors/gce) { inherit inputs; };
          wyse = (import ./nixosModules/flavors/wyse) { inherit inputs; };
          aws = (import ./nixosModules/flavors/aws) { inherit inputs; };
          installer = (import ./nixosModules/flavors/installer) { inherit inputs; };
        };
        traits = {
          microvm-host = (import ./nixosModules/traits/microvm-host) { inherit inputs; };
          bootstrap = (import ./nixosModules/traits/bootstrap) { inherit inputs; };
        };
      };
      homeModules = {
        default = (import ./homeModules/default) { inherit inputs; };
        flavors = {
          standalone = (import ./homeModules/flavors/standalone) { inherit inputs; };
        };
        traits = {
          terminal = (import ./homeModules/traits/terminal) { inherit inputs; };
          dev-tools = (import ./homeModules/traits/dev-tools) { inherit inputs; };
          container-tools = (import ./homeModules/traits/container-tools) { inherit inputs; };
          markdown-tools = (import ./homeModules/traits/markdown-tools) { inherit inputs; };
          misc-tools = (import ./homeModules/traits/misc-tools) { inherit inputs; };
          workstation = (import ./homeModules/traits/workstation) { inherit inputs; };
        };
      };
      overlays = {
        custom = final: prev: {
          nixos-rebuild-local = final.callPackage ./packages/nixos-rebuild-local.nix { };
          gmail-oauth-token-fetcher = final.callPackage ./packages/gmail-oauth-token-fetcher.nix { };
          get-secret = final.callPackage ./packages/get-secret.nix { };
          godot-nvim-open = final.callPackage ./packages/godot-nvim-open.nix { };
          power-menu = final.callPackage ./packages/power-menu.nix { };
          marked = final.callPackage ./packages/marked.nix { };
          captive-portal-handler = final.callPackage ./packages/captive-portal-handler.nix { };
          futo-notes-cli = final.callPackage ./packages/futo-notes-cli.nix { };
        };
      };
      packages.x86_64-linux =
        let
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.allowUnfree = true;
            overlays = [
              self.overlays.custom
            ];
          };
        in
        {
          marked = pkgs.marked;
          captive-portal-handler = pkgs.captive-portal-handler;
          futo-notes-cli = pkgs.futo-notes-cli;
          gmail-oauth-token-fetcher = pkgs.gmail-oauth-token-fetcher;
        };
    };
}
