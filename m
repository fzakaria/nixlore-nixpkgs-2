From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Mon, 21 Jun 2021 11:06:35 +0000
Message-ID: <127438.c864944649@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-864944649
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this [kowainik/tomland#374](https://github.com/kowainik/tomland/issues/374)?

Yes this happened once and then we had a normal random builder flakiness where the build actually succeeded on the machine (judging by the log), but it somehow didn't amount to a success…
