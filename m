From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theforceengine: 1.09.300 -> 1.09.540
Date: Sat, 07 Oct 2023 18:56:31 +0000
Message-ID: <257365.c1751794534@nixpkgs.nixlore.dev>
In-Reply-To: <257365@nixpkgs.nixlore.dev>
References: <257365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257365#issuecomment-1751794534
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> v1.09.530-13-gd029fe2b

Just double-checked the hash and tree -- looks like an upstream issue, the commit that actually bumped the version string printed at startup isn't part of this tag -- it was added right after.
