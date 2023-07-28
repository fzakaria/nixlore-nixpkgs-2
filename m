From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.17.7 -> 4.18.5
Date: Fri, 28 Jul 2023 21:41:18 +0000
Message-ID: <244505.c1656361296@nixpkgs.nixlore.dev>
In-Reply-To: <244505@nixpkgs.nixlore.dev>
References: <244505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244505#issuecomment-1656361296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appeared to succeed on ofborg.

This has me wondering if this is actually a parallelism-induced race condition in ceph's build and has nothing to do with the samba update.
