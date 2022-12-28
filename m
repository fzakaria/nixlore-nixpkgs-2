From: "HiPhish" <HiPhish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please remove the game assets from Wargus
Date: Wed, 28 Dec 2022 21:15:50 +0000
Message-ID: <208078.c1366920345@nixpkgs.nixlore.dev>
In-Reply-To: <208078@nixpkgs.nixlore.dev>
References: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1366920345
X-GitHub-Login: HiPhish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm missing something unique about Nix, but why do we even need to require the game assets inside the package? I don't see other game ports doing that (OpenMW, vcmi, eDuke32, fheroes2, Arx Libertatis). Only DXX Rebirth is downloading additional music files, which again I don't know why it is doing this, but at it least it does not taint the license.

Why not just let the user drop in the assets into whatever directory the application expects. Maybe I don't want the remade music. Maybe I have a different language version of the game.

> Plus: not everything on archive.org is necessary illegal, as stated above with regards to software sources. Who was implying that?

I was implying that because Warcraft 2 is still being sold, e.g. on GOG, and I am not aware of any time when the game was given away by Blizzard. Obviously I am not a lawyer, but I would not hold out my neck on this one.
