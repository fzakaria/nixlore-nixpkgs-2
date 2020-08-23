From: "CloudArtAdmins" <CloudArtAdmins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: protonmail-bridge: 1.2.3-1 -> 1.3.3-1
Date: Sun, 23 Aug 2020 16:40:44 +0000
Message-ID: <96036.c678796419@nixpkgs.nixlore.dev>
In-Reply-To: <96036@nixpkgs.nixlore.dev>
References: <96036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96036#issuecomment-678796419
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may be right.
I'm not familiar with Qt.
`results/protonmail-bridge/bin/protonmail-bridge: symbol lookup error: results/protonmail-bridge/bin/protonmail-bridge: undefined symbol: _ZdlPvm, version Qt_5`
It does run, at least, just need to find out if this is something new in the package or because the version needs to be 5.13.
