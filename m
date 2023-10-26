From: "jpts" <jpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penelope: init at 0.9.2
Date: Thu, 26 Oct 2023 23:00:57 +0000
Message-ID: <240422.rc1373906384@nixpkgs.nixlore.dev>
In-Reply-To: <240422.rc1339288039@nixpkgs.nixlore.dev>
References: <240422@nixpkgs.nixlore.dev> <240422.rc1339288039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240422#discussion_r1373906384
X-GitHub-Login: jpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/penelope/default.nix b/pkgs/development/python-modules/penelope/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      name='penelope',
> +      version='${version}',
> +      scripts=[
> +        'penelope.py',
> +      ],
> +    )
> +    EOF
> +  '';

done :+1:
