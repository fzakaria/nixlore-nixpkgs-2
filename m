From: "justinmoon" <justinmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: fix tests on Darwin
Date: Fri, 25 Feb 2022 20:04:54 +0000
Message-ID: <161611.c1051187411@nixpkgs.nixlore.dev>
In-Reply-To: <161611@nixpkgs.nixlore.dev>
References: <161611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161611#issuecomment-1051187411
X-GitHub-Login: justinmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this issue when I try to install `docker-compose` using `nix-env -iA nixpkgs.docker-compose` on MacOS
https://user-images.githubusercontent.com/4335621/155788875-622c5147-dcd8-4edf-bb01-6b9bfd9398ee.png
