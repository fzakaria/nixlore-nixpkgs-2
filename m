From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.70.0 -> 7.71.0
Date: Wed, 24 Jun 2020 13:11:21 +0000
Message-ID: <91399.c648810481@nixpkgs.nixlore.dev>
In-Reply-To: <91399@nixpkgs.nixlore.dev>
References: <91399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91399#issuecomment-648810481
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to apply the patches on top of `20.03`; which is still on curl `7.68.0`.

The patches cannot be cleanly applied. Meaning we either want to bump that to `7.70.0`, either find a way to properly apply the patches.

I don't really have time to dig into that. Could somebody else have a look?
