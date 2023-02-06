From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Mon, 06 Feb 2023 10:37:38 +0000
Message-ID: <214724.c1418867307@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1418867307
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to reproduce, without success so far. Did you install AMC from configuration.nix, or through nix-env/nix-shell?

(I'm rebuilding my system without the global AMC to test those cases, but it triggered a full Emacs recompilation which will take some time)
