From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: fix 1.3.2 hash mismatch and add passthru.updateScript
Date: Sun, 09 Jul 2023 19:05:38 +0000
Message-ID: <242520.c1627798597@nixpkgs.nixlore.dev>
In-Reply-To: <242520@nixpkgs.nixlore.dev>
References: <242520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242520#issuecomment-1627798597
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin:

```shell
$ nix run nixpkgs#nixpkgs-review -- pr 242520
1 package updated:
iina
1 package built:
iina
```
