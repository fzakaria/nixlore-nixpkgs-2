From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Thu, 21 Oct 2021 00:12:54 +0000
Message-ID: <142415.c948127882@nixpkgs.nixlore.dev>
In-Reply-To: <142415@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#issuecomment-948127882
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uhhh well(had to use reflog to reset :sweat_smile:), just apply this pr as a patch to your PR and when i do changes i'll send a `git diff` patch to the comments so you can apply it
```
git apply - <<< $(curl https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/142415.patch)
```
