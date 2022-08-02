From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unihan-database: 12.1.0 -> 14.0.0
Date: Tue, 02 Aug 2022 22:31:32 +0000
Message-ID: <179866.c1203276957@nixpkgs.nixlore.dev>
In-Reply-To: <179866@nixpkgs.nixlore.dev>
References: <179866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179866#issuecomment-1203276957
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this issue. I undid my refactoring.

----
Result of `nixpkgs-review pr 179866` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- bluefish
- gnome.gnome-applets
- gnome.gucharmap
- mate.mate-applets
- mate.mate-tweak
- unihan-database
