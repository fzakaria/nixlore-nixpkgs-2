From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20210724 -> 20211016
Date: Mon, 01 Nov 2021 09:08:34 +0000
Message-ID: <142650.rc740055453@nixpkgs.nixlore.dev>
In-Reply-To: <142650.rc737367045@nixpkgs.nixlore.dev>
References: <142650@nixpkgs.nixlore.dev> <142650.rc737367045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142650#discussion_r740055453
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -4,11 +4,11 @@
>  }:
>  python2.pkgs.buildPythonApplication rec {

No, there is a `py3` branch, but this is not what upstream releases.
