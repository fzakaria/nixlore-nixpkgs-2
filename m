From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.28.0 -> 2.28.3
Date: Sat, 29 May 2021 09:25:33 +0000
Message-ID: <115558.c850802955@nixpkgs.nixlore.dev>
In-Reply-To: <115558@nixpkgs.nixlore.dev>
References: <115558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115558#issuecomment-850802955
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ari-becker Could you able to make a PR to fix it?

@ryantm See linked pull request, I've left it as a draft since I'm not even sure how to test it locally on my machine to find e.g. `vendorSha256` (so it's currently `lib.fakeSha256` which obviously can't be merged) (I'm still quite new to packaging for nixpkgs).
