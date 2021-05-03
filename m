From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Mon, 03 May 2021 14:38:49 +0000
Message-ID: <119967.c831303314@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#issuecomment-831303314
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this actually have a benefit over using the nixpkgs flake though? Because as far as I know it's not possible to only fetch a subdirectory from github. So you'll always have to fetch the full nixpkgs source anyways.
