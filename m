From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Thu, 23 Nov 2023 10:58:34 +0000
Message-ID: <257692.rc1403221059@nixpkgs.nixlore.dev>
In-Reply-To: <257692.r1746195489@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.r1746195489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1403221059
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix

please drop the commits for ankisyncd package -- it's not used here and unrelated with what we want to do.

I've updated the package in https://github.com/NixOS/nixpkgs/pull/269398 and that'll get merged when that gets merged, there's no hurry.
