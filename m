From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: change generator "name" to "pname" & "version"
Date: Mon, 14 Jun 2021 17:15:07 +0000
Message-ID: <126372.r683147503@nixpkgs.nixlore.dev>
In-Reply-To: <126372@nixpkgs.nixlore.dev>
References: <126372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126372#pullrequestreview-683147503
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm fine with the design choice. I have a couple nitpicks with the implementation.

EDIT: also please rebase to resolve conflicts and alter `overrides.nix` to fix eval
