From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: split outputs
Date: Sun, 22 Aug 2021 21:19:11 +0000
Message-ID: <135343.c903331961@nixpkgs.nixlore.dev>
In-Reply-To: <135343@nixpkgs.nixlore.dev>
References: <135343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135343#issuecomment-903331961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is the only dev output next to mpv I have in my home-manager profile. 

```
 result-dev ⇒ /nix/store/wi8493arxarx96spsmz4ra9br06g5z8s-shared-mime-info-2.1-dev
├──  nix-support
│  └──  propagated-build-inputs
└──  share
   └──  pkgconfig
      └──  shared-mime-info.pc
 result-man ⇒ /nix/store/0pf295vcg2fvamqlc1m981ph38qd0v1j-shared-mime-info-2.1-man
└──  share
   └──  man
      └──  man1
         └──  update-mime-database.1.gz
```
