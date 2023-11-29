From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cached-nix-shell
Date: Wed, 29 Nov 2023 01:28:04 +0000
Message-ID: <257137.c1831046945@nixpkgs.nixlore.dev>
In-Reply-To: <257137@nixpkgs.nixlore.dev>
References: <257137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257137#issuecomment-1831046945
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is not a supported platform for the `cached-nix-shell` package. Would you be able to give some more context on where it is trying to be used?
