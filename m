From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Thu, 10 Sep 2020 01:15:20 +0000
Message-ID: <97370.c689911443@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-689911443
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too many problems with the move to gtk3 (works OK here under KDE), so revert to gtk2 as recommended by upstream:

https://www.audacityteam.org/download/source/
