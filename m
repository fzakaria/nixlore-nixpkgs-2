From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Fri, 30 Jun 2023 12:14:57 +0000
Message-ID: <240246.rc1247796371@nixpkgs.nixlore.dev>
In-Reply-To: <240246.rc1246953798@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.rc1246953798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1247796371
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -90,5 +77,6 @@ python3Packages.buildPythonApplication rec {
>  
>    passthru = {
>      shellPath = "/bin/xonsh";

I forgot to push the change that I had made locally! Doh!
