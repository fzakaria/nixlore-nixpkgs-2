From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double Commander
Date: Fri, 08 Jul 2022 09:21:28 +0000
Message-ID: <178186.c1178757958@nixpkgs.nixlore.dev>
In-Reply-To: <178186@nixpkgs.nixlore.dev>
References: <178186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178186#issuecomment-1178757958
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg, i have no "problem" "with the qt5 version"... :) ... it works just fine... :) ... unlike krusader ::: https://github.com/NixOS/nixpkgs/issues/178445 ... :(

I just asked "do you have any plans to also pack the "gtk" version?" out of curiosity... :)
And with the small concern that if some one only uses only gnome/gtk and installs the doublecmd (qt5) ::: will be also installing some qt5 libraries just for doublecmd, when the necessary libraries for the doublecmd (gtk) are probably already installed and being shared among other gtk programs.

For example, if i want to make a small-as-possible live CD based on gnome, and the only installed qt5 package is doublecmd (qt5) ::: some space could be spared with the doublecmd (gtk) instead...

O.o ... i presume.

So, there is not a big "problem", that i don't mind now ::: but is also not perfect... i do undersand that @AndersonTorres might rather wait for "Free Pascal support for GTK3", and agree that adding "GTK2, an abandoned release of GTK" may just be a swim against the current and a waste of time (if no one needs it for a stronger reason).
