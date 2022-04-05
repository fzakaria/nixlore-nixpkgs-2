From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Tue, 05 Apr 2022 20:40:34 +0000
Message-ID: <166894.r932490546@nixpkgs.nixlore.dev>
In-Reply-To: <166894@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#pullrequestreview-932490546
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test still has to be added to `all-tests.nix` to be picked up by the system, as it stands `nixosTests.envoy` isn't defined
