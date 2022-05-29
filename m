From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Sun, 29 May 2022 16:30:06 +0000
Message-ID: <175306.c1140482613@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1140482613
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test it with Jami later.

In Debian this is packaged as another package https://packages.debian.org/bookworm/amd64/libqt6webenginecore6-bin/filelist and gn is not packaged in -dev. I doubt if gn should be packaged in a qt package.
