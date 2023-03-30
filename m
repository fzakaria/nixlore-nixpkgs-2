From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gotosocial: init at 0.7.0
Date: Thu, 30 Mar 2023 13:09:32 +0000
Message-ID: <202110.rc1153241307@nixpkgs.nixlore.dev>
In-Reply-To: <202110.rc1124052161@nixpkgs.nixlore.dev>
References: <202110@nixpkgs.nixlore.dev> <202110.rc1124052161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202110#discussion_r1153241307
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    longDescription = ''
> +      ActivityPub social network server, written in Golang.
> +      You can keep in touch with your friends, post, read, and
> +      share images and articles. All without being tracked or
> +      advertised to! A light-weight alternative to Mastodon
> +      and Pleroma, with support for clients!
> +    '';
> +    maintainers = with maintainers; [ pbsds ];

Sorry for the delay, i fell off a ladder and broke my arm 🙈  

Will start to work on this soon.
