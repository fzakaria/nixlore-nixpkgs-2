From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pueue: 2.0.0 -> 2.1.0
Date: Sun, 07 Aug 2022 16:27:40 +0000
Message-ID: <185505.c1207441862@nixpkgs.nixlore.dev>
In-Reply-To: <185505@nixpkgs.nixlore.dev>
References: <185505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185505#issuecomment-1207441862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the backlog: I have tried to adapt the #119942 here, and it failed miserably. `buildRustPackage` does not support it yet.

The error is basically the same of #180606
