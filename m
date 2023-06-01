From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1e: fix cross
Date: Thu, 01 Jun 2023 09:38:16 +0000
Message-ID: <225360.c1571697629@nixpkgs.nixlore.dev>
In-Reply-To: <225360@nixpkgs.nixlore.dev>
References: <225360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225360#issuecomment-1571697629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self, this PR contains the trick for fixing

```
warning: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option ‘-m64’
```
