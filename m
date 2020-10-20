From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.avahi: add avahi-with-resolved
Date: Tue, 20 Oct 2020 15:52:57 +0000
Message-ID: <100267.c712952290@nixpkgs.nixlore.dev>
In-Reply-To: <100267@nixpkgs.nixlore.dev>
References: <100267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100267#issuecomment-712952290
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With either `nix-build -A nixosTests.avahi-with-resolved` or `nix build -L .#nixosTests.avahi-with-resolved` (`nixUnstable`). IIRC ofborg's eval tests passed when I pressed the merge button.
