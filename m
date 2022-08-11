From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 6.2.0 -> 6.3.0
Date: Thu, 11 Aug 2022 23:19:49 +0000
Message-ID: <186152.c1212584131@nixpkgs.nixlore.dev>
In-Reply-To: <186152@nixpkgs.nixlore.dev>
References: <186152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186152#issuecomment-1212584131
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186152` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- librsb

  2 packages failed to build:

- python310Packages.scikits-odes
- python39Packages.scikits-odes

  5 packages built:

- gama
- minc_widgets
- octave
- octaveFull
- sundials
