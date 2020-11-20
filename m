From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: customRC causes regular config files not to be imported
Date: Fri, 20 Nov 2020 16:55:45 +0000
Message-ID: <93825.c731283702@nixpkgs.nixlore.dev>
In-Reply-To: <93825@nixpkgs.nixlore.dev>
References: <93825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93825#issuecomment-731283702
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with the latest neovimUtils utilities, you can generate the config your self and choose to not wrap the binary and write the file yourself somewhere else see https://github.com/NixOS/nixpkgs/issues/55376
