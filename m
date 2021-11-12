From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Fri, 12 Nov 2021 00:05:08 +0000
Message-ID: <145469.rc747894150@nixpkgs.nixlore.dev>
In-Reply-To: <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r747894150
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -26,9 +25,8 @@ in python2Packages.buildPythonApplication rec {
>    meta = with lib; {
>      description = "Simple, secure port knocking daemon and client written in Python";
>      homepage    = "http://www.thoughtcrime.org/software/knockknock/";

Current link gives me a 404.

https://github.com/moxie0/knockknock
