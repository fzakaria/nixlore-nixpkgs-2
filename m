From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 20.5.2.7 -> 20.11.4.13
Date: Sat, 28 Nov 2020 23:14:27 +0000
Message-ID: <105224.c735303109@nixpkgs.nixlore.dev>
In-Reply-To: <105224@nixpkgs.nixlore.dev>
References: <105224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105224#issuecomment-735303109
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#105286 makes Clickhouse use the system LLVM instead of compiling its own, which at least seemed to make it evaluate on ofBorg.
