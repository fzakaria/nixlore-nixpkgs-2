From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 30 Apr 2021 14:44:15 +0000
Message-ID: <120447.c830144471@nixpkgs.nixlore.dev>
In-Reply-To: <120447@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#issuecomment-830144471
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and built locally. Turns out there are no tests using `connexion` so we can just drop it from dependencies.
