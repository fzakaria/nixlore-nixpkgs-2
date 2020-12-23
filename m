From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.0
Date: Wed, 23 Dec 2020 07:40:52 +0000
Message-ID: <107412.c749989412@nixpkgs.nixlore.dev>
In-Reply-To: <107412@nixpkgs.nixlore.dev>
References: <107412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107412#issuecomment-749989412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107412` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- noto-fonts-emoji
- python37Packages.afdko
- python37Packages.nototools
- python38Packages.afdko
- python38Packages.nototools
- python39Packages.afdko
- python39Packages.nototools

afdko:
```
error: [Errno 2] No such file or directory: 'c/build_all/detype1' 
```
