From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Thu, 08 Dec 2022 16:36:29 +0000
Message-ID: <204891.c1342992253@nixpkgs.nixlore.dev>
In-Reply-To: <204891@nixpkgs.nixlore.dev>
References: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891#issuecomment-1342992253
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adam-gaia: No worries.

If you think it's good/safe to let the nixos module trim trailing newline by default in the syncthing module, you can always create a PR.
