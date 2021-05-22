From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adguardhome: add support for platforms other than x86_64-linux
Date: Sat, 22 May 2021 13:42:34 +0000
Message-ID: <124026.rc637405619@nixpkgs.nixlore.dev>
In-Reply-To: <124026@nixpkgs.nixlore.dev>
References: <124026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124026#discussion_r637405619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/version.nix b/pkgs/servers/adguardhome/version.nix
> @@ -0,0 +1 @@
> +"0.106.3"

Can we remove this extra file and sed the version in the default.nix?
