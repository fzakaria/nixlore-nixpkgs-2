From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaelch: switch from qt5 to qt6
Date: Mon, 05 Dec 2022 02:15:01 +0000
Message-ID: <202042.c1336638018@nixpkgs.nixlore.dev>
In-Reply-To: <202042@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042#issuecomment-1336638018
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we keep mediaelch-qt5 and mediaelch-qt6 with an alias for mediaelch pointing to the qt5 version.

Qt6 applications do not look great under KDE.
