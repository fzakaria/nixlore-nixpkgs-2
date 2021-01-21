From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development/libraries: stdenv.lib -> lib
Date: Thu, 21 Jan 2021 17:03:57 +0000
Message-ID: <109638.c764795841@nixpkgs.nixlore.dev>
In-Reply-To: <109638@nixpkgs.nixlore.dev>
References: <109638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109638#issuecomment-764795841
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reviewer's sanity, the only files I had to manually change were
- `pkgs/development/libraries/physics/lhapdf/default.nix`
- `pkgs/development/libraries/opencl-clang/default.nix`

everything else is done by running script in the PR linked above.
