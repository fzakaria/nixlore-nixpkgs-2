From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: fix icon path
Date: Sat, 07 May 2022 14:45:19 +0000
Message-ID: <151366.c1120221822@nixpkgs.nixlore.dev>
In-Reply-To: <151366@nixpkgs.nixlore.dev>
References: <151366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151366#issuecomment-1120221822
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M-Gregoire @chuangzhu please cleanup the package when you have the time

notes:
nativeBuildInputs unused
setting profile is not needed anymore
grep for `wrapType2` to find examples in where the files are in a better place
