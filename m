From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Sat, 15 May 2021 13:33:56 +0000
Message-ID: <123095.c841659884@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-841659884
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good reason to do this too is that a smaller bootstrap seed could be stored in nixpkgs itself instead of requiring someone (presumably with special permissions) to host a new binary bootstrap tarball.
