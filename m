From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase,kbfs: Derivation fails on build- fails to produce service script
Date: Thu, 07 Apr 2022 01:07:58 +0000
Message-ID: <167570.c1090975358@nixpkgs.nixlore.dev>
In-Reply-To: <167570@nixpkgs.nixlore.dev>
References: <167570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167570#issuecomment-1090975358
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I reverted back to a different nixpkg when I unlocked home-manager. So this still doesn't work. Moved bug over to home-manager, since I found the system service seems to work
