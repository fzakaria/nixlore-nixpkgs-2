From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eventlet: unbreak on aarch64-darwin
Date: Thu, 21 Jul 2022 20:42:41 +0000
Message-ID: <182344.c1191913843@nixpkgs.nixlore.dev>
In-Reply-To: <182344@nixpkgs.nixlore.dev>
References: <182344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182344#issuecomment-1191913843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not going the route to have platform specific dependencies which are unsupported by upstream. Going to add a fix to python-unstable.
