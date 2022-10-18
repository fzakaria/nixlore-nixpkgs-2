From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 18 Oct 2022 11:56:41 +0000
Message-ID: <186316.c1282268601@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1282268601
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Winter (2022-10-18 13:39:48)
> @winterqt requested changes on this pull request.
> +  "version": "$version",
> 
> The `v` should be stripped from the tag here, as it causes an
> incorrect `version` and `rev`.

Good catch; That's now fixed :+1:
