From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Chatty and feedbackd
Date: Wed, 12 Aug 2020 22:58:42 +0000
Message-ID: <94820.rc469592877@nixpkgs.nixlore.dev>
In-Reply-To: <94820.patch.b6b64cffea44@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev> <94820.patch.b6b64cffea44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820#discussion_r469592877
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, fetchFromGitLab
> +, meson
> +, ninja
> +, pkg-config
> +, cmake

unused
