From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bolero: init at 0.6.2
Date: Fri, 13 May 2022 17:06:09 +0000
Message-ID: <172344.c1126265992@nixpkgs.nixlore.dev>
In-Reply-To: <172344@nixpkgs.nixlore.dev>
References: <172344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172344#issuecomment-1126265992
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it out and it does work so long as one rust nightly toolchain is actually installed and not trying to run with stable rust only, so let's land this :)
