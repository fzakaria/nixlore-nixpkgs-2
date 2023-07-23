From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlr-which-key: init at 0.1.0
Date: Sun, 23 Jul 2023 19:54:21 +0000
Message-ID: <242456.c1646945845@nixpkgs.nixlore.dev>
In-Reply-To: <242456@nixpkgs.nixlore.dev>
References: <242456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242456#issuecomment-1646945845
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@majiru AFAICT this isn't supported by `buildRustPackage`, and in the official Wiki they still use `rec`: https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo
