From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 19:41:28 +0000
Message-ID: <105610.c736774867@nixpkgs.nixlore.dev>
In-Reply-To: <105610@nixpkgs.nixlore.dev>
References: <105610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105610#issuecomment-736774867
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[lukegb@porcorosso:~/Projects/nixpkgs-cacert-blacklist]$ nix-build . -A cacert.tests
/nix/store/aakfh9skbs7jzi6rahkipac21ah5f0cf-verify-the-cacert-filter-output
```
