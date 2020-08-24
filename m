From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 19:50:14 +0000
Message-ID: <96151.c679330985@nixpkgs.nixlore.dev>
In-Reply-To: <96151@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#issuecomment-679330985
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md?rgh-link-date=2020-08-24T19%3A07%3A31Z) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the fix-up commits.
>
> This can be done with:
>
> ```
> git reset HEAD~<num of fix up commits>   # move fix-up commits into unstaged
> git add -- pkgs/                    # move changes into staged
> git commit --amend --no-edit        # add changes to previous commit
> git push ... ... --force            # modify current PR branch
> ```
Done.
