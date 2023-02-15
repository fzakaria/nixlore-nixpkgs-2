From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: harfbuzz: Backport fix for CVE-2023-25193 to stable
Date: Wed, 15 Feb 2023 17:59:34 +0000
Message-ID: <216392.c1431783401@nixpkgs.nixlore.dev>
In-Reply-To: <216392@nixpkgs.nixlore.dev>
References: <216392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216392#issuecomment-1431783401
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially I'm only going to look at porting the first patch, the "arbitrary limit on look-back" is much better than nothing.
