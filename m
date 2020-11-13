From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Fri, 13 Nov 2020 06:24:03 +0000
Message-ID: <103461.rc522677415@nixpkgs.nixlore.dev>
In-Reply-To: <103461.patch.29c95b2e814f@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev> <103461.patch.29c95b2e814f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#discussion_r522677415
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9988,4 +9988,14 @@
>      github = "pulsation";
>      githubId = 1838397;
>    };
> +  govanify = {

This list should be sorted alphabetically, the addition to maintainers should also happen in a seperate commit.
