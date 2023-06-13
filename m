From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tanidvr: init at 1.4.1
Date: Tue, 13 Jun 2023 19:14:21 +0000
Message-ID: <221087.rc1228589244@nixpkgs.nixlore.dev>
In-Reply-To: <221087.patch.d9cecd8689ff@nixpkgs.nixlore.dev>
References: <221087@nixpkgs.nixlore.dev> <221087.patch.d9cecd8689ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221087#discussion_r1228589244
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Please split this change into its own commit called `maintainers: add pho`.
See https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers :)

So two commits in total:
1. `maintainers: add pho`
1. `tanidvr: init at 1.4.1`
