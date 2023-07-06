From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pillow: 9.4.0 -> 9.5.0
Date: Thu, 06 Jul 2023 14:05:13 +0000
Message-ID: <241913.c1623742067@nixpkgs.nixlore.dev>
In-Reply-To: <241913@nixpkgs.nixlore.dev>
References: <241913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241913#issuecomment-1623742067
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build python310Packages.pillow python311Packages.pillow

That is very unrealistic on staging with stdenv rebuilds.
