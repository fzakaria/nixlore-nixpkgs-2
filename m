From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitter: 4.1.0 -> 5.0.1
Date: Tue, 24 Nov 2020 15:46:09 +0000
Message-ID: <92765.c733059591@nixpkgs.nixlore.dev>
In-Reply-To: <92765@nixpkgs.nixlore.dev>
References: <92765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92765#issuecomment-733059591
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bin fails at runtime with:
```
./results/gitter/bin/Gitter: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
```
