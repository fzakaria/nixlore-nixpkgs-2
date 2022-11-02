From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Wed, 02 Nov 2022 12:14:30 +0000
Message-ID: <194232.c1300253550@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#issuecomment-1300253550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto nixos-unstable since the compiler was segfaulting in the branch when building Inkscape. While at it, also updated the commit messages with changelog and CVE links, and upgraded Poppler to latest to fix some more potential crashes.
