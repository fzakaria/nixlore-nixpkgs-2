From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 1.8.3 breaks video rendering in some games, please patch/upgrade
Date: Tue, 21 Feb 2023 06:31:08 +0000
Message-ID: <217237.c1437925283@nixpkgs.nixlore.dev>
In-Reply-To: <217237@nixpkgs.nixlore.dev>
References: <217237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217237#issuecomment-1437925283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it would be very expensive to build everything on every commit.  That's the reason why big rebuilds get merged to `staging` branch.
