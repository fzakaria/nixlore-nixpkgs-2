From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Fri, 16 Aug 2024 16:47:27 +0000
Message-ID: <222407.c2293832823@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2293832823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Errors at `fixupPhase`:

> nix build .#pkgsCross.aarch64-multiplatform.beam.packages.erlang_25.erlang

![image](https://github.com/user-attachments/assets/846459bc-8392-4268-91c5-2f89ed5453a9)

![image](https://github.com/user-attachments/assets/faaa5f53-e677-4cca-909d-bdc54612df3f)
