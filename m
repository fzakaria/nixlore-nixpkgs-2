From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: Support secret options
Date: Tue, 27 Jun 2023 10:09:50 +0000
Message-ID: <239713.c1609202604@nixpkgs.nixlore.dev>
In-Reply-To: <239713@nixpkgs.nixlore.dev>
References: <239713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239713#issuecomment-1609202604
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks good to me.
I've merged the other PR fixing the default database uri so as to not delay this PR too much. There are conflicts now though.

Not adding other hardening options in this PR makes sense to me, it's good that this PR is small.

version 0.18.0 upgrade should be merged soon.
