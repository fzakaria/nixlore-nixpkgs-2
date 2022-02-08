From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgraded vscode-extension-vadimcn-vscode-lldb to the latest version
Date: Tue, 08 Feb 2022 19:35:04 +0000
Message-ID: <158299.rc801991338@nixpkgs.nixlore.dev>
In-Reply-To: <158299.rc801914914@nixpkgs.nixlore.dev>
References: <158299@nixpkgs.nixlore.dev> <158299.rc801914914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158299#discussion_r801991338
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -98,7 +98,7 @@ in stdenv.mkDerivation {
>      description = "A native debugger extension for VSCode based on LLDB";
>      homepage = "https://github.com/vadimcn/vscode-lldb";
>      license = with licenses; [ mit ];
> -    maintainers = with maintainers; [ oxalica ];
> +    maintainers = with maintainers; [ nigelgbanks ];

My bad, I should have repeated all the steps in the template on every push. Thanks!
