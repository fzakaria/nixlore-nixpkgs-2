From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: patch for loading libXcursor
Date: Sun, 21 Aug 2022 20:59:39 +0000
Message-ID: <187762.c1221619921@nixpkgs.nixlore.dev>
In-Reply-To: <187762@nixpkgs.nixlore.dev>
References: <187762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187762#issuecomment-1221619921
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thankfully you found how to inject it, I tried a few hours ago with `LD_LIBRARY_PATH` but that didn't work.  Hope it gets backported to the stable channel.
