From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.9-pikepdf-2.12.2 fails to build on unstable-small
Date: Mon, 02 Aug 2021 14:29:22 +0000
Message-ID: <132394.c891074749@nixpkgs.nixlore.dev>
In-Reply-To: <132394@nixpkgs.nixlore.dev>
References: <132394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132394#issuecomment-891074749
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm: I see the same on nixpkgs-unstable. Looks like a unicode string representation problem?
