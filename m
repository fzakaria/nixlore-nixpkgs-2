From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: use atomic bind mounts
Date: Wed, 20 Oct 2021 20:19:22 +0000
Message-ID: <142412.c948005545@nixpkgs.nixlore.dev>
In-Reply-To: <142412@nixpkgs.nixlore.dev>
References: <142412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142412#issuecomment-948005545
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @Ma27 (_eventually_ useful in the context of https://github.com/NixOS/rfcs/pull/108)
> containers with only the requisite store paths for that system instead of mounting the full /nix/store.
