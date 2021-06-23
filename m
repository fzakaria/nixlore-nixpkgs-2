From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: updates
Date: Wed, 23 Jun 2021 07:01:46 +0000
Message-ID: <127869.c866583825@nixpkgs.nixlore.dev>
In-Reply-To: <127869@nixpkgs.nixlore.dev>
References: <127869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127869#issuecomment-866583825
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to sufficiently test this change.

you can for instance use `nix-build` or even `nix-env -if .` to build and test packages.
