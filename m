From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.0a7 -> 3.11.0b3
Date: Mon, 23 May 2022 17:46:18 +0000
Message-ID: <173998.c1134964589@nixpkgs.nixlore.dev>
In-Reply-To: <173998@nixpkgs.nixlore.dev>
References: <173998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173998#issuecomment-1134964589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently builds on all platforms … and passthru.tests pass on aarch64-darwin. Okay. Everywhere else fails around hatch-vcs.

Edit: Builds on aarch64-darwin, but not on x86_64-darwin
