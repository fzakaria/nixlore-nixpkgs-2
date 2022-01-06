From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: init at 1.1.0
Date: Thu, 06 Jan 2022 12:37:31 +0000
Message-ID: <151136.c1006553064@nixpkgs.nixlore.dev>
In-Reply-To: <151136@nixpkgs.nixlore.dev>
References: <151136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151136#issuecomment-1006553064
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be desirable to add wine as a dependency, Minigalaxy can use it to allow installing Windows games but it's an opt-in option that you can only turn On if Wine is found by Minigalaxy.

I tried to add wine support to the package but minigalaxy fails to find wine executable when installing a Windows game. Help would be appreciated if we want to support Windows games (I prefer to use Lutris for those because they require too much fiddling while Linux games with minigalaxy work out of the box)
