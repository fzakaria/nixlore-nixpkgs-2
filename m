From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add timetagger
Date: Thu, 23 Dec 2021 11:35:23 +0000
Message-ID: <151364.c1000243492@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364#issuecomment-1000243492
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] (Release notes changes) Ran nixos/doc/manual/md-to-db.sh to update generated release notes

As a side note: We have `listenAddress`/`(listen.)address` and a variation of `listen`, `bind`, `ip` and `addr` occurrences in modules instead of `bindAddr`.
