{
  description = "Landing page for a Portuguese Digital marketing agent(Astro + Tailwind + TS)";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    claude-code.url = "github:sadjow/claude-code-nix";
  };
  outputs = {
    nixpkgs,
    claude-code,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    claude = claude-code.packages.${system}.default;
    customAliases = ''
    '';
  in {
    devShells.${system}.default = pkgs.mkShell {
      name = "mariana-landing-page";
      packages = with pkgs; [
        claude
        nodejs_22
        pnpm
        git
        typescript
        typescript-language-server
        tailwindcss-language-server
        astro-language-server
        vscode-langservers-extracted
      ];
      shellHook = ''
        echo -e "\n\033[1;34m⚛️  mariana-landing-page shell activated!\033[0m"
        echo -e "\033[0;90m    → Node:   $(node --version)\033[0m"
        echo -e "\033[0;90m    → pnpm:   $(pnpm --version)\033[0m"
        echo -e "\033[0;90m    → Claude: $(claude --version 2>/dev/null || echo 'ready')\033[0m"
        ZSH_CMDS="${customAliases}" exec zsh
      '';
    };
  };
}
