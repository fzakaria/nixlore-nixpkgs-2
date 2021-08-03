From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 104: tor-0.4.5.7: 3 advisories [7.5]
Date: Tue, 03 Aug 2021 04:34:16 +0000
Message-ID: <132160.c891516344@nixpkgs.nixlore.dev>
In-Reply-To: <132160@nixpkgs.nixlore.dev>
References: <132160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132160#issuecomment-891516344
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVE's have been resolved in Tor releases 0.4.5.9 and 0.4.6.5. See https://lists.torproject.org/pipermail/tor-announce/2021-June/000221.html

The master branch already has 0.4.6.6, so only the nixos-21.05 branch needs to be updated: 0.4.5.7 -> 0.4.5.9
