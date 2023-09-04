From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nftables: add redirect for /etc/hosts to checkRuleset
Date: Mon, 04 Sep 2023 18:18:07 +0000
Message-ID: <241680.r1609876245@nixpkgs.nixlore.dev>
In-Reply-To: <241680@nixpkgs.nixlore.dev>
References: <241680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241680#pullrequestreview-1609876245
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable.
maybe a note in the description of when one would need to modify this option. (or maybe we don't need it to be an option)

is this the full set of files nftables reads from /etc? it seems so. we should have them all by default.

Reviewed-by: mkg20001 <mkg20001@users.noreply.github.com>
