From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Sun, 24 Jul 2022 02:08:07 +0000
Message-ID: <182643.c1193228353@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#issuecomment-1193228353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we are just using the one in node_modules. It does not make sense to vendor it anyway because it must match the lock file.
