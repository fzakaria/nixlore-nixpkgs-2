From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: generate "fixed-hashes.nix" from Nixpkgs attribute
Date: Wed, 07 Jun 2023 11:34:23 +0000
Message-ID: <223104.c1580604520@nixpkgs.nixlore.dev>
In-Reply-To: <223104@nixpkgs.nixlore.dev>
References: <223104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223104#issuecomment-1580604520
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is still missing here? I've rebased this on current master (with some slight changes to account for the new tlpkg packages) and it appears to work great: https://github.com/NixOS/nixpkgs/compare/master...apfelkuchen6:nixpkgs:texlive-nix-fixed-hashes
