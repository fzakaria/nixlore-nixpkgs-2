From: "jumper149" <jumper149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Mon, 21 Jun 2021 08:42:37 +0000
Message-ID: <127438.c864849315@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-864849315
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### blucontrol

I allowed new dependencies and now it builds using nixpkgs rev `0e9230fccec847098ff2c6c1903cdd36340f2562`.
- This is the diff: https://github.com/jumper149/blucontrol/commit/932a84d812e3fbacb8184c40b33256dc1adb08af
- I also made a new release: https://github.com/jumper149/blucontrol/releases/tag/v0.5.1.1
I'm not sure whether this release will end up in nixpkgs or if the diff needs to be backported
