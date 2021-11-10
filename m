From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Wed, 10 Nov 2021 10:35:16 +0000
Message-ID: <139333.c965000502@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#issuecomment-965000502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos-install-tools is a common false negative in nixpkgs-review (I think it has been blacklisted in more recent versions).

yes and yes :)
I think it is due to being a buildEnv but we did not deeper investigate.
