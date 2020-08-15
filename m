From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK31: 3.1.3 -> 3.1.4
Date: Sat, 15 Aug 2020 19:15:15 +0000
Message-ID: <95460.c674437309@nixpkgs.nixlore.dev>
In-Reply-To: <95460@nixpkgs.nixlore.dev>
References: <95460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95460#issuecomment-674437309
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.
> 
> This can be done with:
> 
> ```
> git reset HEAD~1                    # move fixup commits into unstaged
> git add -- pkgs/                    # move changes into staged
> git commit --amend --no-edit        # add changes to previous commit
> git push ... ... --force            # modify current PR branch
> ```

I think it's OK now.
