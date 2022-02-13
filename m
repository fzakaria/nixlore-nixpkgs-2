From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Sun, 13 Feb 2022 00:02:18 +0000
Message-ID: <153476.c1037593718@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1037593718
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will have to be retargeted at staging because it causes a rebuild even when python support is disabled.
