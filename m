From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs 0.2.4 -> 0.2.5
Date: Sun, 23 Oct 2022 15:23:28 +0000
Message-ID: <197239.c1288137053@nixpkgs.nixlore.dev>
In-Reply-To: <197239@nixpkgs.nixlore.dev>
References: <197239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197239#issuecomment-1288137053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 fails with:

```
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)
error: could not compile `log` due to previous error
```
