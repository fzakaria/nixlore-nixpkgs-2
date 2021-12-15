From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin: can't install, depends on outdated openssl version
Date: Wed, 15 Dec 2021 14:45:30 +0000
Message-ID: <150842.c994859598@nixpkgs.nixlore.dev>
In-Reply-To: <150842@nixpkgs.nixlore.dev>
References: <150842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150842#issuecomment-994859598
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question, did you apply any of the methods specified on the error message? It's to confirm if it still does not install even applying them.

For example, I also use unstable and a tool called `ovftool` which has the same issue, but if I specify the method b on my configuration, I'm able to install it.
