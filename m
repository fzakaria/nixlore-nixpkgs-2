From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: Use prebuilt z3
Date: Sat, 03 Dec 2022 18:41:27 +0000
Message-ID: <204330.c1336216132@nixpkgs.nixlore.dev>
In-Reply-To: <204330@nixpkgs.nixlore.dev>
References: <204330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204330#issuecomment-1336216132
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also added a `checkPhase` that tests if the SMT solver is not broken
