From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.colored-man-pages: init at unstable-2022-04-30
Date: Thu, 17 Nov 2022 16:25:49 +0000
Message-ID: <201645.rc1025417450@nixpkgs.nixlore.dev>
In-Reply-To: <201645.rc1025412741@nixpkgs.nixlore.dev>
References: <201645@nixpkgs.nixlore.dev> <201645.rc1025412741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201645#discussion_r1025417450
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/colored-man-pages.nix b/pkgs/shells/fish/plugins/colored-man-pages.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "0ifqdbaw09hd1ai0ykhxl8735fcsm0x2fwfzsk7my2z52ds60bwa";
> +  };
> +
> +  meta = {
> +    description = "Fish shell plugin to colorize man pages";
> +    homepage = "https://github.com/PatrickF1/colored_man_pages.fish";
> +    license = lib.licenses.mit;
> +  };

Done :)
