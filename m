From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 7.8.6 -> 8.0.1
Date: Wed, 23 Mar 2022 03:01:01 +0000
Message-ID: <165324.c1075864987@nixpkgs.nixlore.dev>
In-Reply-To: <165324@nixpkgs.nixlore.dev>
References: <165324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165324#issuecomment-1075864987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails with:
```
/nix/store/x2zbyl2l4xayv4d5is0b31plfq8xjjym-binutils-2.35.2/bin/ld: cannot find -lgrass_vector.8.0
collect2: error: ld returned 1 exit status
```
