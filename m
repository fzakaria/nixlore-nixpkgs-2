From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable automerge in GitHub settings?
Date: Wed, 17 Feb 2021 12:08:32 +0000
Message-ID: <113354.c780513388@nixpkgs.nixlore.dev>
In-Reply-To: <113354@nixpkgs.nixlore.dev>
References: <113354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113354#issuecomment-780513388
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, we'd need to make some checks required (auto-merge is already enabled).

The problem with making checks required is that you can't commit to master anymore - so that requires careful planning.
