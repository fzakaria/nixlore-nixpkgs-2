From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/{sway,cagebreak}: Disable on aarch64-linux
Date: Thu, 27 May 2021 12:42:45 +0000
Message-ID: <124583.c849601532@nixpkgs.nixlore.dev>
In-Reply-To: <124583@nixpkgs.nixlore.dev>
References: <124583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124583#issuecomment-849601532
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're also testing sway on 32-bit x86, which also seems to be failing sometimes. Is that something we also want to disable?

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.sway.i686-linux/all
