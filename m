From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nostr-rs-relay: init at 0.8.9
Date: Mon, 24 Apr 2023 14:27:45 +0000
Message-ID: <227946.rc1175371571@nixpkgs.nixlore.dev>
In-Reply-To: <227946.patch.bb28ce2edac5@nixpkgs.nixlore.dev>
References: <227946@nixpkgs.nixlore.dev> <227946.patch.bb28ce2edac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227946#discussion_r1175371571
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7809,6 +7809,11 @@
>      githubId = 2469618;
>      name = "Junji Hashimoto";
>    };
> +  jurraca = {
> +    email = "julienu@pm.me";
> +    github = "jurraca";

`githubId` is required.
