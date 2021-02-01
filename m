From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] glibc: 2.31 -> 2.31-74 (CVE-2019-25013 CVE-2020-29562 CVE-2021-3326)
Date: Mon, 01 Feb 2021 18:00:51 +0000
Message-ID: <109123.c771043149@nixpkgs.nixlore.dev>
In-Reply-To: <109123@nixpkgs.nixlore.dev>
References: <109123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109123#issuecomment-771043149
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if I had [create/edit] hydra powers, I would make a `staging-next-20.09` and change the hydra jobset, but I don't :(

For the 21.05 release, I think will change the creation steps to point to a `staging-next-YY-MM`,
