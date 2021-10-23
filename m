From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Sat, 23 Oct 2021 07:08:55 +0000
Message-ID: <115406.c950107972@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-950107972
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and re-bootstrapped with QEMU VM now. PR description is also updated.

I hope bootstrap tools can be uploaded and this PR can be merged soon to make fundamental `stdenv` available. It makes everything, including fixing other packages, way much easier for native platform.

PS: I'm not sure who is the right person to ask for uploading bootstrap tools. Please cc them if anyone knows.
