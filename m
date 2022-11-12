From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Package bumps should reference release notes
Date: Sat, 12 Nov 2022 20:04:01 +0000
Message-ID: <200922.rc1020800482@nixpkgs.nixlore.dev>
In-Reply-To: <200922.patch.8e4f5036eea2@nixpkgs.nixlore.dev>
References: <200922@nixpkgs.nixlore.dev> <200922.patch.8e4f5036eea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200922#discussion_r1020800482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -51,7 +51,7 @@ See the nixpkgs manual for more details on [standard meta-attributes](https://ni
>  
>  In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.
>  
> -For package version upgrades and such a one-line commit message is usually sufficient.
> +For package version upgrades a simple commit message indicating the old and new version with a reference to the release notes or changelog are sufficient.

It is not quite clear that the headline is a must and the changelog is a should.
