From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Sat, 12 Jun 2021 15:14:07 +0000
Message-ID: <125977.c860066840@nixpkgs.nixlore.dev>
In-Reply-To: <125977@nixpkgs.nixlore.dev>
References: <125977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125977#issuecomment-860066840
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handing over to @maralorn now, the queued builds didn't finish in time sadly. Our CI aggregate jobs all succeed on `x86_64-linux` (or at least should according to my local testing), so it is just a case of waiting for the queue, checking for extra regressions and marking the remaining failures as broken.
