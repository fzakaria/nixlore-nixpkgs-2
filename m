From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 01:26:50 +0000
Message-ID: <97101.rc531305100@nixpkgs.nixlore.dev>
In-Reply-To: <97101.rc510545441@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.rc510545441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r531305100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -10,6 +10,9 @@
>  , doxygen
>  , ncurses
>  , wxGTK
> +, wxmac
> +, darwin

@fricklerhandwerk please address this.
