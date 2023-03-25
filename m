From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Sat, 25 Mar 2023 23:37:41 +0000
Message-ID: <222323.c1483947707@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1483947707
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really sure how much people even care about cross-compiling texlive. There are various cross fixes sprinkled around in `bin.nix`, suggesting that people somewhat care, but on the other hand combining doesn't work without emulator (and as far as I can tell has never worked).

That's definitely a useful feature (to be able to crosscompile texlive), FWIW.
