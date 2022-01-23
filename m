From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Sun, 23 Jan 2022 12:21:59 +0000
Message-ID: <156110.c1019473912@nixpkgs.nixlore.dev>
In-Reply-To: <156110@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#issuecomment-1019473912
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested compilation on Gentoo Linux x86_64 with `sandbox=true` - looks ok
```console
$ ./result/bin/bazel --version
bazel 5.0.0- (@non-git)
```
