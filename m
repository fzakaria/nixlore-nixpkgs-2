From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-desktop: init at 3.5.7
Date: Tue, 12 Oct 2021 13:06:31 +0000
Message-ID: <141362.rc727118321@nixpkgs.nixlore.dev>
In-Reply-To: <141362.patch.3866d03434d6@nixpkgs.nixlore.dev>
References: <141362@nixpkgs.nixlore.dev> <141362.patch.3866d03434d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141362#discussion_r727118321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4054,6 +4054,12 @@
>      githubId = 16470252;
>      name = "Gemini Lasswell";
>    };
> +  gbtb = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
