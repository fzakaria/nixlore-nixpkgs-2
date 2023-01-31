From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using docker during a nix build
Date: Tue, 31 Jan 2023 05:41:54 +0000
Message-ID: <213526.c1409794987@nixpkgs.nixlore.dev>
In-Reply-To: <213526@nixpkgs.nixlore.dev>
References: <213526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213526#issuecomment-1409794987
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If all you need is a live postgresql database, you can use `postgresqlTestHook`.
