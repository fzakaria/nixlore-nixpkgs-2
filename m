From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Thu, 18 Feb 2021 02:04:20 +0000
Message-ID: <113230.c780987610@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-780987610
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns thanks, pushed it to the PR! Hope you don't mind me attaching you as the author.

@zowoq, can you double check if it works for you? It breaks for me the same way `master` branch does: complaining about lack of KVM support in my VM.
