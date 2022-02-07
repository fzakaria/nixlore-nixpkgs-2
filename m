From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add jonringer for all backport PRs
Date: Mon, 07 Feb 2022 22:56:12 +0000
Message-ID: <158267.rc801128739@nixpkgs.nixlore.dev>
In-Reply-To: <158267.rc800521438@nixpkgs.nixlore.dev>
References: <158267@nixpkgs.nixlore.dev> <158267.rc800521438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158267#discussion_r801128739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -7,6 +7,9 @@
>  # For documentation on this file, see https://help.github.com/articles/about-codeowners/
>  # Mentioned users will get code review requests.
>  
> +# Release managers, release branch only
> +/ @jonringer

hard to know, I don't think there's been a backport to release-21.11 since the merge of this.

https://github.com/NixOS/nixpkgs/pull/158493 doesn't really count because I'm a python codeowner
