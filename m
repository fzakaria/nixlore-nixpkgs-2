From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: qemu-6.1.0: 1 advisory [6.5]
Date: Sun, 06 Mar 2022 12:46:44 +0000
Message-ID: <160707.c1059956601@nixpkgs.nixlore.dev>
In-Reply-To: <160707@nixpkgs.nixlore.dev>
References: <160707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160707#issuecomment-1059956601
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on master since we have QEMU 6.2.0.  It's not included in 6.1.1 though, so needs to be fixed on stable. Probably after [we have 6.1.1](https://github.com/NixOS/nixpkgs/pull/162654) since it'd be a merge conflict.
