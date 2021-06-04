From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Avoid including both the wrapped and unwrapped versions.
Date: Fri, 04 Jun 2021 15:51:06 +0000
Message-ID: <125669.c854830367@nixpkgs.nixlore.dev>
In-Reply-To: <125669@nixpkgs.nixlore.dev>
References: <125669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125669#issuecomment-854830367
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your fork is old 
i use this to keep my fork up to date
```
#!/usr/bin/env bash
# if not done before 
# git remote add upstream https://github.com/NixOS/nixpkgs.git

git fetch upstream
git checkout master
git rebase upstream/master
git push
```
