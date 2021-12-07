From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: add gre virtual interfaces
Date: Tue, 07 Dec 2021 15:46:46 +0000
Message-ID: <148637.c988049162@nixpkgs.nixlore.dev>
In-Reply-To: <148637@nixpkgs.nixlore.dev>
References: <148637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148637#issuecomment-988049162
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looking good! the test runs with both scripted and networkd setups, but looks like an unrelated change broke the static test. other than that, seems good to me.

Great!  The `static` test should now be fixed.
