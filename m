From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cura Build Freezes on `test_sockets.py`
Date: Fri, 26 Jun 2020 06:52:24 +0000
Message-ID: <91544.c650009109@nixpkgs.nixlore.dev>
In-Reply-To: <91544@nixpkgs.nixlore.dev>
References: <91544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91544#issuecomment-650009109
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running against the nixos-unstable branch as indicated by your initial post; however, I get the exact same error.  (As to be expected.)

It's likely caused by the build issue fixed in #91440 yesterday.  So if you wait until unstable is synced up with master again you'll be able to get my error instead of yours.
