From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.16.0 -> 2.17.1
Date: Fri, 27 Nov 2020 12:02:41 +0000
Message-ID: <105130.c734802330@nixpkgs.nixlore.dev>
In-Reply-To: <105130@nixpkgs.nixlore.dev>
References: <105130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105130#issuecomment-734802330
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ccing all maintainers:  @thedavidmeister @nyanloutre @RaghavSood @th0rgal

Honest question - what's the point of maintaining this in nixpkgs? AppImage should work just fine via appimage-run and with the release cycle of ~2 weeks this will get obsoleted by the time it is merged to master, not to mention reaching the unstable channel.
