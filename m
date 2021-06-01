From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Tue, 01 Jun 2021 12:35:30 +0000
Message-ID: <120260.c852088567@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#issuecomment-852088567
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR removes the `user_creation_max_duration` option (not found in synapse codebase at all)
> 
> Was removed in [matrix-org/synapse@1c4f05d](https://github.com/matrix-org/synapse/commit/1c4f05db41eab20f8be4ac2dac0f7e86b0b7e1fd)

Thanks for finding this! I've updated the commit message.
