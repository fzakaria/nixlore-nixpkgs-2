From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piper: 0.5.1 -> 0.7
Date: Sun, 21 Aug 2022 15:36:39 +0000
Message-ID: <187758.c1221568946@nixpkgs.nixlore.dev>
In-Reply-To: <187758@nixpkgs.nixlore.dev>
References: <187758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187758#issuecomment-1221568946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also fix the double wrapping?

```
 ➜ ./result/bin/piper
./result/bin/piper  ./result/bin/.piper-wrapped             ./result/bin/..piper-wrapped-wrapped
```
