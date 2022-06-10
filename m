From: "bpaulin" <bpaulin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault-medusa: init at 0.3.5
Date: Fri, 10 Jun 2022 20:10:02 +0000
Message-ID: <177196.rc894857115@nixpkgs.nixlore.dev>
In-Reply-To: <177196.rc894819142@nixpkgs.nixlore.dev>
References: <177196@nixpkgs.nixlore.dev> <177196.rc894819142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177196#discussion_r894857115
X-GitHub-Login: bpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault-medusa/default.nix b/pkgs/tools/security/vault-medusa/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec{

thanks, done
