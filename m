From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirula: init at unstable-2021-07-11
Date: Sun, 01 Aug 2021 11:54:03 +0000
Message-ID: <132241.rc680499969@nixpkgs.nixlore.dev>
In-Reply-To: <132241.patch.22655015eb2f@nixpkgs.nixlore.dev>
References: <132241@nixpkgs.nixlore.dev> <132241.patch.22655015eb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132241#discussion_r680499969
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11006,6 +11006,12 @@
> [...]
>      }];
>    };
> +  twitchyliquid64 = {
> +    name = "Tom";
> +    email = "twitchyliquid64@ciphersink.net";
> +    github = "twitchyliquid64";
> +    githubId = 6328589;
> +  };

Separate commit: `maintainers: add twitchyliquid64`
