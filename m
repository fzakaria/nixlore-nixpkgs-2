From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manual-combined.drv
Date: Sun, 12 Feb 2023 08:17:02 +0000
Message-ID: <215924.c1426969462@nixpkgs.nixlore.dev>
In-Reply-To: <215924@nixpkgs.nixlore.dev>
References: <215924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215924#issuecomment-1426969462
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're using a pretty old snapshot of unstable. a lot has changed in docs generation since then and a few incompatibilities with home-manager have been fixed, can you update to a recent unstable snapshot and try again?
