From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk11: add src.zip for IDEs
Date: Tue, 29 Sep 2020 17:08:49 +0000
Message-ID: <95081.c700853383@nixpkgs.nixlore.dev>
In-Reply-To: <95081@nixpkgs.nixlore.dev>
References: <95081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95081#issuecomment-700853383
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner  yes, it does seem to work fine :) 

also added to openjdk14, but unable to test if metals works with it as it is limited to java 11 atm. I did check the symlink though and it was resolving.
