From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: init at 0.3.11
Date: Sun, 05 Feb 2023 01:54:59 +0000
Message-ID: <214014.c1416898382@nixpkgs.nixlore.dev>
In-Reply-To: <214014@nixpkgs.nixlore.dev>
References: <214014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214014#issuecomment-1416898382
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lacking rustfmt is non-fatal, the log suggests, and it's the compilation of rocksdb failing. You can try using system rocksdb.
