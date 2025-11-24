{
  # このFlakeが依存する外部リポジトリ（他のFlake）を定義します
  description = "My NixOS configuration";

  inputs = {
    # 依存関係1: NixOSの主要なパッケージセット
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    
    # 依存関係2: ホームマネージャー（個人のユーザー設定管理ツール）
    home-manager = {
      url = "github:nix-community/home-manager";
      # nixpkgsのバージョンを外部のパッケージセットと合わせることで一貫性を保つ
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Flakeの出力（システム設定、パッケージ、開発シェルなど）を定義します
  outputs = { self, nixpkgs, home-manager }@inputs: {
    
    # 1. NixOSの設定を出力として定義
    nixosConfigurations = {
      # 'nixos-config' はホスト名や任意の識別子です。
      # ご自身のPCのホスト名に合わせて変更してください（例: "my-laptop"）
      "nixos-config" = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux"; # アーキテクチャに合わせて変更
        
        # モジュール（設定ファイル）のインポート
        modules = [
          # 従来のconfiguration.nixをメインの設定としてインポート
          ./configuration.nix 
          # Home Managerを有効化する場合のモジュール
          home-manager.nixosModules.home-manager
          
          # その他、ハードウェア設定や別の設定ファイルなど
          ./hardware-configuration.nix
        ];
      };
    };
  };
}
