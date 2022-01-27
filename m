From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 108: barrier-2.3.3: 5 advisories [8.8]
Date: Thu, 27 Jan 2022 18:49:53 +0000
Message-ID: <147857.c1023537255@nixpkgs.nixlore.dev>
In-Reply-To: <147857@nixpkgs.nixlore.dev>
References: <147857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147857#issuecomment-1023537255
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by https://github.com/NixOS/nixpkgs/pull/150274, I believe (cc @risicle -- check me on this?).

According to the CVE descriptions, 2.4.0 is not vulnerable to any of these issues, and it was backported to 21.05.

(Please reopen if I'm wrong.)
