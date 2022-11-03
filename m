From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No module named 'blib2to3'" running Black 22.10.0 with Python 3.9 with nixpkgs 22.05
Date: Thu, 03 Nov 2022 11:23:57 +0000
Message-ID: <199285.c1301959462@nixpkgs.nixlore.dev>
In-Reply-To: <199285@nixpkgs.nixlore.dev>
References: <199285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199285#issuecomment-1301959462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing blib2to3 works in nixpkgs master and is installed correct. This is probably an issue in poetry2nix or more likely your nix code, so closing this.
