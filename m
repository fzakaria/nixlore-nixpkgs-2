From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Pick GVariant security patches
Date: Wed, 14 Dec 2022 18:20:55 +0000
Message-ID: <206078.c1351905421@nixpkgs.nixlore.dev>
In-Reply-To: <206078@nixpkgs.nixlore.dev>
References: <206078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206078#issuecomment-1351905421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the current `staging-next` iteration.  The slowest path is `*-darwin` and that's around 50% rebuilt at this point already.
