From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add systemd to LD_LIBRARY_PATH for journald log driver
Date: Sat, 22 May 2021 09:59:21 +0000
Message-ID: <123997.c846384998@nixpkgs.nixlore.dev>
In-Reply-To: <123997@nixpkgs.nixlore.dev>
References: <123997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123997#issuecomment-846384998
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd` is a buildInput in the package itself, does this fix the issue?

This ~~should~~ do work, too.
