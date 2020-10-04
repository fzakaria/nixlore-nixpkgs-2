From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.localzone: revert dnspython downgrade and mark as broken
Date: Sun, 04 Oct 2020 15:12:24 +0000
Message-ID: <99568.c703269685@nixpkgs.nixlore.dev>
In-Reply-To: <99568@nixpkgs.nixlore.dev>
References: <99568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99568#issuecomment-703269685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about removing the `dnspython_1` alias which you proposed shortly in #99567?

Edit: Ah, used by `electrum`.
