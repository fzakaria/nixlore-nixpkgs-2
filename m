From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.7.4 -> 2.9.0
Date: Tue, 30 Nov 2021 08:39:53 +0000
Message-ID: <147829.r818707499@nixpkgs.nixlore.dev>
In-Reply-To: <147829@nixpkgs.nixlore.dev>
References: <147829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147829#pullrequestreview-818707499
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/147829#issuecomment-982403566)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-147829]$ ./results/chezmoi/bin/chezmoi 
Manage your dotfiles across multiple diverse machines, securely
[...]
...ew/pr-147829]$ ./results/chezmoi/bin/chezmoi --version
chezmoi version v2.9.0, built by nixpkgs
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
