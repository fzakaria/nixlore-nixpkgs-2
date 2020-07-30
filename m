From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Thu, 30 Jul 2020 20:19:15 +0000
Message-ID: <94243.r458725543@nixpkgs.nixlore.dev>
In-Reply-To: <94243@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#pullrequestreview-458725543
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the change! 

A similar PR was submitted a few days ago too: https://github.com/NixOS/nixpkgs/pull/93811, but we were waiting for a test. Since this one has also tests, @adrian-gierakowski do you mind if we continue from this PR? The changes are almost identical save the name of the function and this one has a test case.
