From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] ocaml fixes due to findlib changes
Date: Mon, 06 Sep 2021 00:20:52 +0000
Message-ID: <136821.c913255056@nixpkgs.nixlore.dev>
In-Reply-To: <136821@nixpkgs.nixlore.dev>
References: <136821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136821#issuecomment-913255056
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there's a lot still queued up but many failures are already visible: https://hydra.nixos.org/eval/1702118?full=1&compare=1700369#tabs-now-fail

E.g. https://hydra.nixos.org/build/151271341 (jackline), https://hydra.nixos.org/build/150650387 (virt-top)
