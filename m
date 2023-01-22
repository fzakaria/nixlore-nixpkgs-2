From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pprintpp: add patch to remove u from open()
Date: Sun, 22 Jan 2023 10:08:43 +0000
Message-ID: <212057.c1399445507@nixpkgs.nixlore.dev>
In-Reply-To: <212057@nixpkgs.nixlore.dev>
References: <212057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212057#issuecomment-1399445507
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212057` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.audio-metadata
- python311Packages.audio-metadata

  4 packages built:

- python310Packages.pprintpp
- python310Packages.tbm-utils
- python311Packages.pprintpp
- python311Packages.tbm-utils
