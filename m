From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Sun, 01 Dec 2024 09:40:11 +0000
Message-ID: <161369.rc1864801343@nixpkgs.nixlore.dev>
In-Reply-To: <161369.patch.49766a0213de@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev> <161369.patch.49766a0213de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#discussion_r1864801343
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix b/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix
> @@ -0,0 +1,66 @@
> +{ lib
> +, stdenvNoCC

Please format with the new formatter. Other than that the PR looks good.
