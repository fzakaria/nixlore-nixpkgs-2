From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Wed, 19 Oct 2022 20:27:17 +0000
Message-ID: <189269.c1284534845@nixpkgs.nixlore.dev>
In-Reply-To: <189269@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#issuecomment-1284534845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cli also changes files in the state directory and that does not play nicely with DynamicUser.
