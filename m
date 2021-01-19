From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avocode: 4.10.4 -> 4.11.0
Date: Tue, 19 Jan 2021 10:20:38 +0000
Message-ID: <109908.r571098226@nixpkgs.nixlore.dev>
In-Reply-To: <109908@nixpkgs.nixlore.dev>
References: <109908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109908#pullrequestreview-571098226
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs `libdrm`.
```
result/bin/avocode: error while loading shared libraries: libdrm.so.2: cannot open shared object file: No such file or directory
```
