From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Sun, 04 Jul 2021 15:49:17 +0000
Message-ID: <99196.c873614998@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#issuecomment-873614998
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use `preHook` to check how old the last backup is

Is that even possible in an append-only scenario?
