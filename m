From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: stdenv.mkDerivation: topologically sorted phases
Date: Wed, 07 Sep 2022 15:30:06 +0000
Message-ID: <189714.c1239544080@nixpkgs.nixlore.dev>
In-Reply-To: <189714@nixpkgs.nixlore.dev>
References: <189714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189714#issuecomment-1239544080
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This functionality overlaps with `runHook`. Could this be integrated?

Maybe improve and generalize them before integrating them?
 - #175605
