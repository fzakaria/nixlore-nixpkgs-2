From: "shreerammodi" <shreerammodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inklecate: init at 1.0.0
Date: Thu, 08 Jul 2021 16:27:19 +0000
Message-ID: <129591.rc666346490@nixpkgs.nixlore.dev>
In-Reply-To: <129591.rc666034282@nixpkgs.nixlore.dev>
References: <129591@nixpkgs.nixlore.dev> <129591.rc666034282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129591#discussion_r666346490
X-GitHub-Login: shreerammodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    homepage        = "https://www.inklestudios.com/ink/";
> +    downloadPage    = "${repo}/releases";
> +    license         = lib.licenses.mit;
> +    platforms       = platforms.linux ++ platforms.darwin;
> +    maintainers     = with maintainers; [ shreerammodi ];
> +  };
> +}
> +

![Screen Shot 2021-07-08 at 9 26 36 AM](https://user-images.githubusercontent.com/67710369/124958061-991cf180-dfce-11eb-8d9d-0e16af58d6d5.png)
