From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron player: init at 2.0.8
Date: Wed, 26 Aug 2020 10:54:39 +0000
Message-ID: <96253.c680807918@nixpkgs.nixlore.dev>
In-Reply-To: <96253@nixpkgs.nixlore.dev>
References: <96253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96253#issuecomment-680807918
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have other packages which are not build from source, even though they could be. Building electron applications always tends to be a tedious process, but can also be done later if someone has the motivation to do it.
having analytics turned on by default is not nice, but doesn't change the license to unfree IMHO.
