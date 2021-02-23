From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Tue, 23 Feb 2021 22:40:15 +0000
Message-ID: <114156.rc581442154@nixpkgs.nixlore.dev>
In-Reply-To: <114156@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r581442154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5714,6 +5714,12 @@
>      githubId = 115218;
>      name = "Felix Richter";
>    };
> +  malvo = {

Please put this into a separate commit with the message ``maintainers: add malvo``.
