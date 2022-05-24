From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Tue, 24 May 2022 07:48:35 +0000
Message-ID: <168113.c1135528709@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1135528709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it important to you that this makes 22.05?

No, it is not -- but thanks for asking.

If the nixpkgs-genie gave me one wish, it would be #168413 so we can finally commit a `bootstrap-files` hash for mips64el, which has been blocking pretty much all progress on that platform for a few months now.

Also, I know I need to update the manual docbook for this PR.  I'm still waiting for pandoc to rebuild.  Will do so as soon as it finishes building.
