From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Wed, 06 Jul 2022 22:31:54 +0000
Message-ID: <180387.r1030780814@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#pullrequestreview-1030780814
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe you can somehow incorporate `makeBinaryWrapper` or `makeWrapper` into this, instead of rolling your own? not sure if there's a good way to do that :thinking:
