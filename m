From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 13:08:07 +0000
Message-ID: <153211.rc778067752@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777498194@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777498194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778067752
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> +let

What about `nixos/minimal-eval.nix`?
