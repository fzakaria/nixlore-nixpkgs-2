From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmove: init at 1.2
Date: Tue, 02 May 2023 11:12:05 +0000
Message-ID: <229453.rc1182408779@nixpkgs.nixlore.dev>
In-Reply-To: <229453.rc1182392258@nixpkgs.nixlore.dev>
References: <229453@nixpkgs.nixlore.dev> <229453.rc1182392258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229453#discussion_r1182408779
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/proxmove/derivation.nix b/pkgs/tools/admin/proxmove/derivation.nix
> @@ -0,0 +1,39 @@
> +{ lib

Yea I can never figure out which is preferable. I've submitted like that before, but then come across packages which do have the split. Personally I agree on the join, so I'll push that update as well.
