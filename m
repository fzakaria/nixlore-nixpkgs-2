From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Bug_compiling_using_Agda_when_Unicode_=E2=9F=A8=E2=9F=A9_is?= =?utf-8?q?_in_file_system?=
Date: Thu, 12 May 2022 22:21:08 +0000
Message-ID: <172752.c1125471921@nixpkgs.nixlore.dev>
In-Reply-To: <172752@nixpkgs.nixlore.dev>
References: <172752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172752#issuecomment-1125471921
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: `export LANG=C.UTF-8`. I wonder if that should be done by default somewhere.
