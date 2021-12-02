From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: 2020.1.2007551 -> 2020.1.2179737
Date: Thu, 02 Dec 2021 03:23:26 +0000
Message-ID: <148224.c984257877@nixpkgs.nixlore.dev>
In-Reply-To: <148224@nixpkgs.nixlore.dev>
References: <148224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148224#issuecomment-984257877
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target `master` first then backport to `release-21.11`. `nixos-21.11` is a read-only branch.

I guess it will be nice to draft the PR when switching the base so CODEOWNERs won't be pinged.
