From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:08:14 +0000
Message-ID: <245243.c1677626644@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#issuecomment-1677626644
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest having a section in `CONTRIBUTING.md`, like the Nixpkgs manual, that covers the larger/common languages/frameworks, essentially just linking to the corresponding `README.md`.

@FRidh This would fit into the new `pkgs/README.md`, but that can be in a future change.

> Maybe after that we could use a tool (e.g. sphinx or whatever we use now for the manual) to compile the various README.md into a contributing manual.

I like the idea! It's a bit ironic to move away from rendering the docs ourselves only to render them ourselves again later, but it does make sense when looking at the whole thing :P
