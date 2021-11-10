From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bullet: 2.87 -> 3.17
Date: Wed, 10 Nov 2021 18:03:30 +0000
Message-ID: <145385.c965601913@nixpkgs.nixlore.dev>
In-Reply-To: <145385@nixpkgs.nixlore.dev>
References: <145385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145385#issuecomment-965601913
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145385` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- openrw

  14 packages built:

- bullet
- enlightenment.econnman
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- openmw
- openmw-tes3mp
- python38Packages.pythonefl
- python39Packages.pythonefl
- stuntrally
- vdrift-bin

Tested `stuntrally`, `vdrift-bin`, `terminology`, `ephoto` and `evisum`. `vdrift-bin` didn't work on my machine, but it is also not working in `master` so the error is probably not related to the PR.
