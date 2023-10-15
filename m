From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sun, 15 Oct 2023 18:16:16 +0000
Message-ID: <216782.rc1359923498@nixpkgs.nixlore.dev>
In-Reply-To: <216782.rc1300464506@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.rc1300464506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1359923498
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,38 @@
> +{ lib , stdenv, fetchgit, qpdf, libpaper, asciidoc, }:

I consider this to be a matter of personal taste, not a nixpkgs rule and your version is wasting precious on-screen lines of text, but whatever, I wan't this merged after ½ a year
