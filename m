From: "fonnyx" <fonnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: unstable-2020-08-07 -> 0.8.1
Date: Sat, 11 Mar 2023 19:50:57 +0000
Message-ID: <220195.c1464998471@nixpkgs.nixlore.dev>
In-Reply-To: <220195@nixpkgs.nixlore.dev>
References: <220195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220195#issuecomment-1464998471
X-GitHub-Login: fonnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the following successfully:
- built and ran tes3mp, tes3mp-server and openmw-wizard (x86_64-linux)
- connected to the server from the client, made a new character and verified data persistence
- connected to a https://github.com/TES3MP/TES3MP/releases/tag/tes3mp-0.8.1 armv7l server from the client
- connected to the server from a https://github.com/TES3MP/TES3MP/releases/tag/tes3mp-0.8.1 Win64 client
