From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.bpf: disable kfunc test on aarch64
Date: Sat, 04 Feb 2023 05:33:37 +0000
Message-ID: <214485.c1416668151@nixpkgs.nixlore.dev>
In-Reply-To: <214485@nixpkgs.nixlore.dev>
References: <214485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214485#issuecomment-1416668151
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And let's make sure this actually works...

@ofborg build nixosTests.bpf
