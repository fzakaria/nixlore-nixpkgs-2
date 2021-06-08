From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] survex: init at 1.2.44
Date: Tue, 08 Jun 2021 09:52:20 +0000
Message-ID: <126145.rc647295180@nixpkgs.nixlore.dev>
In-Reply-To: <126145.rc647198369@nixpkgs.nixlore.dev>
References: <126145@nixpkgs.nixlore.dev> <126145.rc647198369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126145#discussion_r647295180
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/survex/default.nix b/pkgs/applications/misc/survex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "Free Software/Open Source software package for mapping caves";
> +    longDescription = ''
> +      Survex is a Free Software/Open Source software package for mapping caves,
> +      licensed under the GPL. It is designed to be portable and can be run on a
> +      variety of platforms, including Linux/Unix, macOS, and Microsoft Windows.
> +    '';
> +    homepage = "https://www.gnu.org/software/hello/manual/";
> +    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";

[NEWS](https://github.com/ojwb/survex/blob/master/NEWS) seems to have updated changelog information.
