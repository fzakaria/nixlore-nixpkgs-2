From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zigpy-znp: 0.6.4 -> 0.7.0
Date: Sat, 22 Jan 2022 21:47:40 +0000
Message-ID: <155984.c1019363610@nixpkgs.nixlore.dev>
In-Reply-To: <155984@nixpkgs.nixlore.dev>
References: <155984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155984#issuecomment-1019363610
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bugfixes only, no API changes. https://github.com/zigpy/zigpy-znp/releases/tag/v0.7.0

And the home-assistant tests still pass. Also upstream just bumped the dependencies without any further changes. https://github.com/zigpy/zigpy-znp/releases/tag/v0.7.0

  3 packages built:

- home-assistant-component-tests.zha
- python310Packages.zigpy-znp
- python39Packages.zigpy-znp
