From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openethereum, udpt: remove verifyCargoDeps
Date: Sat, 15 Aug 2020 01:32:42 +0000
Message-ID: <95467.c674329606@nixpkgs.nixlore.dev>
In-Reply-To: <95467@nixpkgs.nixlore.dev>
References: <95467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95467#issuecomment-674329606
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure was because my builder ran out of disk space :sweat: 

This is a no-op, since that attr no longer exists (it's the default behavior now).
