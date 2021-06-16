From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools not properly wrapped
Date: Wed, 16 Jun 2021 21:19:56 +0000
Message-ID: <126873.c862734593@nixpkgs.nixlore.dev>
In-Reply-To: <126873@nixpkgs.nixlore.dev>
References: <126873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126873#issuecomment-862734593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fakedrake try `nix-build -A clang-tools` in a recent nixpkgs git checkout or add nixpkgs-unstable as a nix channel.
