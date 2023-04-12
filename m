From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fnm doesn't work without steam-run
Date: Wed, 12 Apr 2023 12:40:50 +0000
Message-ID: <202401.c1505206855@nixpkgs.nixlore.dev>
In-Reply-To: <202401@nixpkgs.nixlore.dev>
References: <202401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202401#issuecomment-1505206855
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a Steam issue. It's more of a general unpatched binaries issue.

Anyway, I've been using https://github.com/Mic92/nix-ld for a while now, and it solved all my issues with `node` and `fnm`.

Still sucks that `fnm` doesn't work out of the box, though.
