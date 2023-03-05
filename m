From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero-{cli,gui}: 0.18.1.2 -> 0.18.2.0
Date: Sun, 05 Mar 2023 09:46:25 +0000
Message-ID: <219570.c1455040546@nixpkgs.nixlore.dev>
In-Reply-To: <219570@nixpkgs.nixlore.dev>
References: <219570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219570#issuecomment-1455040546
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, please drop the 1eb471e8726949f0dc9e15c395cacc2adbe130d7 commit from the PR. According to the build log, the Trezor support is not built.
