From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Wed, 19 Feb 2025 20:41:43 +0000
Message-ID: <211169.c2669715108@nixpkgs.nixlore.dev>
In-Reply-To: <211169@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#issuecomment-2669715108
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this PR be resurrected? I'd be interested in seeing it merged!

As for Avahi and resolved conflicts, I think an assertion should be enough. The user can then decide how they want to proceed, whether they want Avahi or resolved to take priority.
