From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Add support for an XBOOTLDR partition
Date: Mon, 13 Nov 2023 23:57:20 +0000
Message-ID: <260241.r1728386847@nixpkgs.nixlore.dev>
In-Reply-To: <260241@nixpkgs.nixlore.dev>
References: <260241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260241#pullrequestreview-1728386847
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for your contribution! 
I think a nice to have for this kind of feature is having the `nixos-generate-config` pick it up automatically and generate the appropriate configuration, but that can come in a later change. Maybe a mention in the NixOS manual would be good too.

Are you intending on actively maintaining this feature? If yes, can you add yourself to the `maintainer-list.nix` file and to the `meta.maintainers` of your tests?
