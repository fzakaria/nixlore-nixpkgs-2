From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Sat, 03 Apr 2021 15:21:15 +0000
Message-ID: <104205.c812879641@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205#issuecomment-812879641
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, its up to you, just be aware we don't have any CI anymore for that package set. I'd strongly recommend working with upstream at migrating to a newer Python version.

Note also Python 3.6 will be removed for NixOS 21.11.
