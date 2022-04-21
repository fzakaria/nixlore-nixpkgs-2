From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: 2.7.0 -> 2.8.0
Date: Thu, 21 Apr 2022 16:51:08 +0000
Message-ID: <169477.c1105464444@nixpkgs.nixlore.dev>
In-Reply-To: <169477@nixpkgs.nixlore.dev>
References: <169477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169477#issuecomment-1105464444
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And while we're at it, we can remove `nix-unstable` since the frequent release schedule makes it unnecessary. `nix-unstable` is often older than the most recent stable release...
