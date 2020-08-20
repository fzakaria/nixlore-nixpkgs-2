From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Thu, 20 Aug 2020 12:32:57 +0000
Message-ID: <95808.c677636959@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-677636959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:shrug:  Almost all such problems I've seen around nixos.org apparently do come from `/run/opengl-driver`, so improving that would most likely be helpful to some people.  We don't have many other library impurities, I think.
