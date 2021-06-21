From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase-5.15.2 fails to build
Date: Mon, 21 Jun 2021 23:44:12 +0000
Message-ID: <127688.c865417203@nixpkgs.nixlore.dev>
In-Reply-To: <127688@nixpkgs.nixlore.dev>
References: <127688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127688#issuecomment-865417203
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to build it 
@9332bcad1813a87d7cd51e94dd9fd4a4aa11093c
and @96b4d11ad58e6b314f7a6928e0fb23920eeaf6fa
`nix-build '.' -A libsForQt5.qt5.qtbase`
