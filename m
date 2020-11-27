From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-re2: init at 0.1.20210601
Date: Fri, 27 Nov 2020 19:27:42 +0000
Message-ID: <99938.c734960884@nixpkgs.nixlore.dev>
In-Reply-To: <99938@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938#issuecomment-734960884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99938` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python27Packages.google-re2

  2 packages built:

- python37Packages.google-re2
- python38Packages.google-re2
```
 ERROR: Package 'google-re2' requires a different Python: 2.7.18 not in '~=3.6'
```
