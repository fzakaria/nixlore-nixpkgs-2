From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: remove due to replication of ts
Date: Mon, 05 Jun 2023 15:15:30 +0000
Message-ID: <154288.c1576997528@nixpkgs.nixlore.dev>
In-Reply-To: <154288@nixpkgs.nixlore.dev>
References: <154288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154288#issuecomment-1576997528
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason why some aliases are prefixed with an explicit pkgs. and some aren't?

Hm, both work, thus I removed the `pkgs` prefix and rebased onto master to resolve the conflict :)
