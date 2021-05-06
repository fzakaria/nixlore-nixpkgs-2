From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Thu, 06 May 2021 16:22:19 +0000
Message-ID: <121606.c833658492@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-833658492
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rmcgibbo it is definitely supported upstream (see e.g. aarch64 wheels on https://pypi.org/project/qiskit-terra/#files), so I'm confused by these build errors.

I stand corrected.

> How can I get your bot to re-run aarch64 tests? I just pushed updates that should fix this.

I just did it manually, but hopefully I'll add that feature soon (https://github.com/rmcgibbo/r-rmcgibbo/issues/3). Edit: the bot ran and updated the prior comment, it looks like it only built a single package... Not sure what that's all about.

If the failures persist, perhaps opening an upstream for guidance would be appropriate. Or does one already exist?
