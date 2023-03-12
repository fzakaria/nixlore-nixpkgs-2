From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: fix doc installation
Date: Sun, 12 Mar 2023 11:42:45 +0000
Message-ID: <220592.c1465171754@nixpkgs.nixlore.dev>
In-Reply-To: <220592@nixpkgs.nixlore.dev>
References: <220592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220592#issuecomment-1465171754
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog says `--docdir` was introduced in Dune 2.9. I suppose we can conditionally add the argument for dune_3?
