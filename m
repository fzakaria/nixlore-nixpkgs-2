From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.1.4 -> 15.2.2
Date: Fri, 05 Aug 2022 17:16:38 +0000
Message-ID: <183718.rc939012025@nixpkgs.nixlore.dev>
In-Reply-To: <183718.rc933448230@nixpkgs.nixlore.dev>
References: <183718@nixpkgs.nixlore.dev> <183718.rc933448230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183718#discussion_r939012025
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
> @@ -1,14 +1,22 @@
> [...]
> -    "GITLAB_PAGES_VERSION": "1.59.1",
> -    "GITLAB_SHELL_VERSION": "14.7.4",
> -    "GITLAB_WORKHORSE_VERSION": "15.1.4"
> -  }
> +    "GITALY_SERVER_VERSION": "15.2.1",
> +    "GITLAB_PAGES_VERSION": "1.61.1",
> +    "GITLAB_SHELL_VERSION": "14.9.0",
> +    "GITLAB_WORKHORSE_VERSION": "15.2.1"

@yayayayaka I'd appreciate thoughts on this, if you have any :)
