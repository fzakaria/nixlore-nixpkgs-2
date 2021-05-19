From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-qt: 1.1.4 -> 1.3.0
Date: Wed, 19 May 2021 10:02:08 +0000
Message-ID: <123629.c843948675@nixpkgs.nixlore.dev>
In-Reply-To: <123629@nixpkgs.nixlore.dev>
References: <123629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123629#issuecomment-843948675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, xorg.libxcb is now required on Linux:

https://github.com/FedoraQt/adwaita-qt/blob/b348762c7d5f92fb8cbbcb781c94ed675bf916f8/CMakeLists.txt#L25
