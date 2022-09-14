From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEs with plugins?
Date: Wed, 14 Sep 2022 00:50:30 +0000
Message-ID: <189183.c1246098033@nixpkgs.nixlore.dev>
In-Reply-To: <189183@nixpkgs.nixlore.dev>
References: <189183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189183#issuecomment-1246098033
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to install plugins as separate derivations in the /nix/store, then symlinking is a better approach.
