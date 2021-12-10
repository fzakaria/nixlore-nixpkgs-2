From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix missing gschema settings
Date: Fri, 10 Dec 2021 18:54:35 +0000
Message-ID: <106711.c991215778@nixpkgs.nixlore.dev>
In-Reply-To: <106711@nixpkgs.nixlore.dev>
References: <106711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106711#issuecomment-991215778
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheAncientGoat any reason why we can't take this PR out of draft so we can merge it? AFAIK the approach in this PR of using `wrapGAppsHook` solves the problem and is the correct solution (https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks). I would approve this PR.
