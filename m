From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.2.6 -> 3.2.7
Date: Sat, 29 Oct 2022 18:05:40 +0000
Message-ID: <198467.c1295921629@nixpkgs.nixlore.dev>
In-Reply-To: <198467@nixpkgs.nixlore.dev>
References: <198467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198467#issuecomment-1295921629
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `rsync`, `--help`, new transfer and retrying a transfer all work fine. I don't have a host to test `rsync-ssl` with.

Since this changes stdenv I suppose it can't be merged until after branch off?
