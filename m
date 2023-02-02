From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansi-escape-sequences-cli: init at 0.1.4
Date: Thu, 02 Feb 2023 10:04:32 +0000
Message-ID: <212639.rc1094306193@nixpkgs.nixlore.dev>
In-Reply-To: <212639.rc1092977667@nixpkgs.nixlore.dev>
References: <212639@nixpkgs.nixlore.dev> <212639.rc1092977667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212639#discussion_r1094306193
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansi/default.nix b/pkgs/development/tools/ansi/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    longDescription = ''
> +      CLI utility called "ansi" to quickly get ANSI escape sequences. Supports
> +      the colors and styles, such as bold or italic.";
> +    '';
> +    homepage = "https://github.com/phip1611/ansi-escape-sequences-cli";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ phip1611 ];
> +  };

resolved
