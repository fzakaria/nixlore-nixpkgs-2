From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix build on aarch64
Date: Sun, 25 Oct 2020 01:49:43 +0000
Message-ID: <100807.c716080506@nixpkgs.nixlore.dev>
In-Reply-To: <100807@nixpkgs.nixlore.dev>
References: <100807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100807#issuecomment-716080506
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in getting back to this. After seeing #101594 I realized that the patch only applies to the component that is subsequently disabled, so is completely unnecessary, Oops. Closing in favor of #101594.
