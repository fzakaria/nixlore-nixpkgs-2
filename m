From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 20:06:40 +0000
Message-ID: <239622.rc1240932823@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240918089@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240918089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240932823
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-dotnet-lockfiles.nix b/maintainers/scripts/update-dotnet-lockfiles.nix
> @@ -0,0 +1,63 @@
> +{}:
> +

any particular reason for this?  this script was inspired by update.nix, and it's not like that.
