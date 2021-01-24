From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: init at 3.1.0
Date: Sun, 24 Jan 2021 00:53:58 +0000
Message-ID: <110642.rc563219269@nixpkgs.nixlore.dev>
In-Reply-To: <110642.patch.aa2c0b210563@nixpkgs.nixlore.dev>
References: <110642@nixpkgs.nixlore.dev> <110642.patch.aa2c0b210563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110642#discussion_r563219269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10484,4 +10484,10 @@
>      github = "zupo";
>      githubId = 311580;
>    };
> +  jbcrail = {

Please put this into a separate commit with the message ``maintainers: add jbcrail``.
