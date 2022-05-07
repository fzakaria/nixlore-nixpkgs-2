From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove stdenv adapter cruft
Date: Sat, 07 May 2022 18:46:58 +0000
Message-ID: <171982.c1120263013@nixpkgs.nixlore.dev>
In-Reply-To: <171982@nixpkgs.nixlore.dev>
References: <171982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171982#issuecomment-1120263013
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would post to Nixpkgs to make sure no one is using or. Or maybe @siraben can teach us how to do a deprecation cycle like `stdenv.lib` -> `lib` used?

i searched github for them but all i can find is nixpkgs forks

eg. `useGoldLinker` is still being used so i didn't remove that
