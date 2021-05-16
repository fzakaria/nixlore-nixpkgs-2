From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minio: 2021-05-11T23-27-41Z -> 2021-05-16T05-32-34Z
Date: Sun, 16 May 2021 10:05:16 +0000
Message-ID: <123218.c841795268@nixpkgs.nixlore.dev>
In-Reply-To: <123218@nixpkgs.nixlore.dev>
References: <123218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123218#issuecomment-841795268
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also as a note `src.rev` is not a commit sha, it's just whatever: https://github.com/NixOS/nixpkgs/blob/3fbdcefe1d133f9a1d8a870bbd79eacb6ca6dc05/pkgs/servers/minio/default.nix#L23 is set to. But that's what it was set to before these changes so I've kept it as it was
