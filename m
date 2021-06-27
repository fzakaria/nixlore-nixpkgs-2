From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: enable tee unconditionally
Date: Sun, 27 Jun 2021 11:06:43 +0000
Message-ID: <128297.c869143581@nixpkgs.nixlore.dev>
In-Reply-To: <128297@nixpkgs.nixlore.dev>
References: <128297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128297#issuecomment-869143581
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pycairo on darwin:

```
$ nix-build -A python3Packages.pycairo
/nix/store/ji9vdvdf4acrcw1pznz40f5dwa3nx65i-python3.8-pycairo-1.20.1
```
