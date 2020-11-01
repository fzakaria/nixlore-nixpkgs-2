From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: add flavor metadata
Date: Sun, 01 Nov 2020 22:12:15 +0000
Message-ID: <102005.c720159818@nixpkgs.nixlore.dev>
In-Reply-To: <102005@nixpkgs.nixlore.dev>
References: <102005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102005#issuecomment-720159818
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full disclosure, I was only thinking about hydra. And there's no hydra jobs which use linuxManualConfig.

If there was usage, then ofborg with checkMeta = true; would have caught this.
