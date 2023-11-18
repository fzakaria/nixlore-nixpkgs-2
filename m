From: "mtalexan" <mtalexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `podman` package run-time requires `catatonit`, but isn't including it
Date: Sat, 18 Nov 2023 23:36:53 +0000
Message-ID: <243350.c1817678024@nixpkgs.nixlore.dev>
In-Reply-To: <243350@nixpkgs.nixlore.dev>
References: <243350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243350#issuecomment-1817678024
X-GitHub-Login: mtalexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be a problem anymore. It might have been something with the default config in Fedora 38 at some prior time (since Nix podman doesn't include a config). I just installed it a few different times on different systems and I'm not getting the problem anymore.
