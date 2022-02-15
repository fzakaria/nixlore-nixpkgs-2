From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icecat-bin: drop
Date: Tue, 15 Feb 2022 16:49:10 +0000
Message-ID: <160186.c1040509382@nixpkgs.nixlore.dev>
In-Reply-To: <160186@nixpkgs.nixlore.dev>
References: <160186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160186#issuecomment-1040509382
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory this could be replaced with a source build, given that they still seem to rebase on to the latest Firefox ESR series. But that would likely be alot more work and they're not even bothering doing tags anymore. https://git.savannah.gnu.org/cgit/gnuzilla.git

Maybe librewolf is an alternative users may want to consider.
