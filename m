From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-emoji: 2.034 -> 2.038 [Unicode 15.0]
Date: Mon, 03 Oct 2022 11:46:57 +0000
Message-ID: <194105.c1265323277@nixpkgs.nixlore.dev>
In-Reply-To: <194105@nixpkgs.nixlore.dev>
References: <194105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194105#issuecomment-1265323277
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested all reverse deps locally on x86_64-linux, ofborg failures are timeouts:

```
5 packages built:
deltachat-desktop noto-fonts-emoji python310Packages.nototools python39Packages.nototools twitter-color-emoji
```
