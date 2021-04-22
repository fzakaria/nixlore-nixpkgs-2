From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] readline80 -> readline81
Date: Thu, 22 Apr 2021 10:02:25 +0000
Message-ID: <108721.c824708787@nixpkgs.nixlore.dev>
In-Reply-To: <108721@nixpkgs.nixlore.dev>
References: <108721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108721#issuecomment-824708787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 I am not sure it is necessary to introduce alias for this, but I can if you wish.

If anyone uses readline80 still then they would get an eval error instead of a nice message to use readline81. I think we should add one.
