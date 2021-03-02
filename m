From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.4 -> 2.13.0
Date: Tue, 02 Mar 2021 19:54:23 +0000
Message-ID: <102699.c789172005@nixpkgs.nixlore.dev>
In-Reply-To: <102699@nixpkgs.nixlore.dev>
References: <102699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102699#issuecomment-789172005
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omasanori I backed out the cypari2 update in December when merging the 8.9 -> 9.2 sage migration (795baaa89ead82852c2477f8f458b908fa448234).

Edit: It relanded in 15fd117e71bfd809e3cd413abd4198874460d4b2.
