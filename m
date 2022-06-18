From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Sat, 18 Jun 2022 20:46:37 +0000
Message-ID: <177669.c1159559187@nixpkgs.nixlore.dev>
In-Reply-To: <177669@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#issuecomment-1159559187
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @AtilaSaraiva is this package expected to run in ARM machines?
> 
> It would be interesting to see, but I can't see why not. Afaik the program is pure python, and it only creates a Dockerfile (or Singularity.def).

Well, ofborg is complaining. Dunno if related, tho.
