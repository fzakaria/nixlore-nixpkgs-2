From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] [22.05] Prepare for backporting Chromium M105
Date: Fri, 02 Sep 2022 22:53:13 +0000
Message-ID: <189520.c1235958288@nixpkgs.nixlore.dev>
In-Reply-To: <189520@nixpkgs.nixlore.dev>
References: <189520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189520#issuecomment-1235958288
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to drop 76b1ca1c35d6973686579934591dc7a7517499f5 as it isn't supported in 22.05 (I already had a feeling this might be too new as I never saw it before):
https://gist.github.com/GrahamcOfBorg/206ad0bc8eb62a15d3f827f97904ba2d
