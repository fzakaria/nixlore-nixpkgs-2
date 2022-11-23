From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Wed, 23 Nov 2022 16:23:43 +0000
Message-ID: <201937.c1325337369@nixpkgs.nixlore.dev>
In-Reply-To: <201937@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#issuecomment-1325337369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also passes this e2e test in hercules-ci-effects: https://github.com/hercules-ci/hercules-ci-effects/blob/master/effects/netlify/test/default.nix

OfBorg darwin builds haven't started. I'm inclined to ignore those. EDIT: Not inclined. Darwin patches are deleted; starting my own build now.
