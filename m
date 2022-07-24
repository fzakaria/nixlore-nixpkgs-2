From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Sun, 24 Jul 2022 02:11:03 +0000
Message-ID: <182643.c1193228819@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#issuecomment-1193228819
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, we are just using the one in node_modules. It does not make sense to vendor it anyway because it must match the lock file.

Makes sense. Wonder why we didn't use the one in node_modules all this time then.
