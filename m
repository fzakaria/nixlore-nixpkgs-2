From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ruby,neovim}: fix build with content-addressed derivations
Date: Thu, 08 Feb 2024 22:29:42 +0000
Message-ID: <258705.c1935035491@nixpkgs.nixlore.dev>
In-Reply-To: <258705@nixpkgs.nixlore.dev>
References: <258705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258705#issuecomment-1935035491
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kind of difficult to review due to the number of rebuilds. Any suggestions for a more limited way to run `nixpkgs-review` which verifies that this 1) fixes the problem and 2) doesn't break anything else?
