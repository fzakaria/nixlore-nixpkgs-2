From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scriv: init at 1.2.0
Date: Fri, 03 Feb 2023 10:22:11 +0000
Message-ID: <212603.rc1095638246@nixpkgs.nixlore.dev>
In-Reply-To: <212603.rc1095382112@nixpkgs.nixlore.dev>
References: <212603@nixpkgs.nixlore.dev> <212603.rc1095382112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212603#discussion_r1095638246
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/scriv/default.nix b/pkgs/applications/version-management/scriv/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, python3

Keep it is fine, these two ought to be identical (modulo the splicing).
