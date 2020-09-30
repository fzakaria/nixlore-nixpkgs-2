From: "codingkoi" <codingkoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Wed, 30 Sep 2020 16:11:21 +0000
Message-ID: <98475.c701491342@nixpkgs.nixlore.dev>
In-Reply-To: <98475@nixpkgs.nixlore.dev>
References: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-701491342
X-GitHub-Login: codingkoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that helps. I wasn't able to figure out which package was using it. I'll see if I can remove LibreOffice and try again to see if that works around it. I use that so infrequently.

**Edit:** Hmm, I don't actually have that installed, so it must be getting pulled in from something else.
