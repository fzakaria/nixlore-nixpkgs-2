From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: 5.4.0 -> 6.0.0
Date: Sat, 11 Dec 2021 15:42:41 +0000
Message-ID: <149981.c991687916@nixpkgs.nixlore.dev>
In-Reply-To: <149981@nixpkgs.nixlore.dev>
References: <149981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149981#issuecomment-991687916
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to break:

```
2 packages failed to build:
python38Packages.pyscf python39Packages.pyscf

1 package built:
libcint
```
