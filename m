From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Mon, 01 Mar 2021 04:16:20 +0000
Message-ID: <114523.rc584437058@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584223222@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584223222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584437058
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ metadark ];
> +    platforms = platforms.unix;
> +  };
> +}
> +
> +# TODO: Enable guiSupport by default once it's more than just a stub
> +# TODO: Add nbdSupport, requires packaging libndb

Oh, I'm flattered! <3
Many thanks, I will accept your suggestion :)
