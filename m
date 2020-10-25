From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hardening default for pkgsMusl to reenable -pie
Date: Sun, 25 Oct 2020 15:16:28 +0000
Message-ID: <101606.c716164344@nixpkgs.nixlore.dev>
In-Reply-To: <101606@nixpkgs.nixlore.dev>
References: <101606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101606#issuecomment-716164344
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked that pkgsMusl.openssl now build a pie executable (it currently does not on nixos-unstable)
