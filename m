From: "sandikata" <sandikata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Thu, 28 Jul 2022 12:30:52 +0000
Message-ID: <164436.c1198077864@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1198077864
X-GitHub-Login: sandikata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely will work with nouveau (if they're improved)
For this you must have MESA drivers Nvidia sucks in linux.
All the hardware acceleration pass through MESA
