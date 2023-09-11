From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build conflict after trying to install different versions of java
Date: Mon, 11 Sep 2023 03:01:39 +0000
Message-ID: <254459.c1713086137@nixpkgs.nixlore.dev>
In-Reply-To: <254459@nixpkgs.nixlore.dev>
References: <254459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254459#issuecomment-1713086137
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected. You can't install two binaries with the same name into the global environment.
