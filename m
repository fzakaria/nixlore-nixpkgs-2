From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 32.1.1 -> 32.2.0
Date: Tue, 16 May 2023 22:22:58 +0000
Message-ID: <232307.c1550434310@nixpkgs.nixlore.dev>
In-Reply-To: <232307@nixpkgs.nixlore.dev>
References: <232307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232307#issuecomment-1550434310
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be backported to 22.11 since `python2` is still usable there. Afterwards, we should drop `palemoon` and redirect users to the `palemoon-bin` package.
