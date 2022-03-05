From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build unstable.kicad
Date: Sat, 05 Mar 2022 23:08:23 +0000
Message-ID: <162913.c1059847288@nixpkgs.nixlore.dev>
In-Reply-To: <162913@nixpkgs.nixlore.dev>
References: <162913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162913#issuecomment-1059847288
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wxWidgets was updated in https://github.com/NixOS/nixpkgs/pull/157848
https://nixpk.gs/pr-tracker.html?pr=157848

its currently in staging-next so you may either use that branch or overlay the package
https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Pre-flakes
