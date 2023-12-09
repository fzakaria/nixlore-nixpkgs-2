From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Sat, 09 Dec 2023 13:45:56 +0000
Message-ID: <260871.c1848414661@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1848414661
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simplified wrapper fixes some additional issues like #272670 / #272972.
Another thing I noticed is that it enables support for the compact title bar (on Gnome at least).
