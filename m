From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.molecule{,-docker}: init
Date: Fri, 30 Jun 2023 09:28:03 +0000
Message-ID: <156612.c1614389849@nixpkgs.nixlore.dev>
In-Reply-To: <156612@nixpkgs.nixlore.dev>
References: <156612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156612#issuecomment-1614389849
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ilpianista do you still have any interest left in advancing this PR further? I can have a stab at it if anything.

molecule-docker is deprecated, and replaced by molecule-plugins (which provides all the drivers in different packages). I've tried to package them, but failed as I lack the required knowledge. Please take this over :pray:
