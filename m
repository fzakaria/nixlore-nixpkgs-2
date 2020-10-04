From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.stevedore: 3.2.0 -> 3.2.2
Date: Sun, 04 Oct 2020 16:39:24 +0000
Message-ID: <99501.r501639459@nixpkgs.nixlore.dev>
In-Reply-To: <99501@nixpkgs.nixlore.dev>
References: <99501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99501#pullrequestreview-501639459
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/99501
1 package failed to build:
python37Packages.optuna

21 packages built:
jenkins-job-builder nox papis python37Packages.bandit python37Packages.bugwarrior python37Packages.cliff python37Packages.doc8 python37Packages.dogpile_cache python37Packages.jenkins-job-builder python37Packages.papis python37Packages.stevedore python37Packages.subliminal python37Packages.virtualenvwrapper python38Packages.bandit python38Packages.bugwarrior python38Packages.cliff python38Packages.doc8 python38Packages.dogpile_cache python38Packages.stevedore python38Packages.subliminal python38Packages.virtualenvwrapper
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
