From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: remove pcre as a native build input
Date: Wed, 05 Jul 2023 20:18:09 +0000
Message-ID: <233830.c1622436817@nixpkgs.nixlore.dev>
In-Reply-To: <233830@nixpkgs.nixlore.dev>
References: <233830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233830#issuecomment-1622436817
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke it for other systems too, there's no lib/zsh/5.9/zsh/pcre.so anymore, the binary is linked with pcre so i assumed it was working
