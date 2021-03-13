From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 11:05:49 +0000
Message-ID: <112477.c798164088@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798164088
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Thanks for the clarification. I definitely thing we should encourage people to configure their app with nix. However what about the others? Do we want to add a runtime.exs by default? I don't see any downsides but it wouldn't be needed for most right? That would tend me to leave it to overriding. Perhaps we should add a note in the documentation about it once your PR is merged?
