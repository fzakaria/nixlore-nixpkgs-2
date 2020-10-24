From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hardening default for pkgsMusl to reenable -pie
Date: Sat, 24 Oct 2020 23:59:14 +0000
Message-ID: <101606.c716070781@nixpkgs.nixlore.dev>
In-Reply-To: <101606@nixpkgs.nixlore.dev>
References: <101606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101606#issuecomment-716070781
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also add the entire explanation to the commit message? Right now we do not have anything helpful in the commit message. If we have to go back to this (e.g. due to git blame) we wouldn't really see why that was done or how we ended up doing this.
