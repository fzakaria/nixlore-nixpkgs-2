From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: qemu does not build with vmnet support
Date: Sun, 16 Oct 2022 16:46:49 +0000
Message-ID: <195459.c1280006741@nixpkgs.nixlore.dev>
In-Reply-To: <195459@nixpkgs.nixlore.dev>
References: <195459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195459#issuecomment-1280006741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Colin Arnott ***@***.***> writes:

> are there any other features or flags we should be enabling to maintain compatibility with homebrew? (as that is how the qemu docs suggest installing on macos)

Yes, I'd merge PRs to add any other features our QEMU package is still missing.
