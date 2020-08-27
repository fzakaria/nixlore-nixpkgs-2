From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.9.0-rc2: NixOS stage1 boot does not recognize disk
Date: Thu, 27 Aug 2020 20:21:20 +0000
Message-ID: <96466.c682171066@nixpkgs.nixlore.dev>
In-Reply-To: <96466@nixpkgs.nixlore.dev>
References: <96466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96466#issuecomment-682171066
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this happens on a vanilla upstream kernel, it's usually worth it to start a bisect and post about it on the LKML.
