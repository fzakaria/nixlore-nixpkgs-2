From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml: fix assembler detection for aarch64-darwin
Date: Sat, 27 Feb 2021 08:25:00 +0000
Message-ID: <114525.c787035662@nixpkgs.nixlore.dev>
In-Reply-To: <114525@nixpkgs.nixlore.dev>
References: <114525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114525#issuecomment-787035662
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both this and #114526 target staging in to increase the chances of being picked up by #105026 rebase.

Is there something inherently bad about targeting `staging` with something that doesn't trigger a ton of rebuilds?
