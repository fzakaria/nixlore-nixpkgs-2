From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: honor systemdSupport
Date: Tue, 12 Apr 2022 12:35:58 +0000
Message-ID: <161015.c1096670344@nixpkgs.nixlore.dev>
In-Reply-To: <161015@nixpkgs.nixlore.dev>
References: <161015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161015#issuecomment-1096670344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the opportunity to also remove `ncurses ? null` and move an alias. Lets see what ofborg thinks about that.
