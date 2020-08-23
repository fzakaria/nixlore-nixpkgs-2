From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: adds tpm support
Date: Sun, 23 Aug 2020 01:01:40 +0000
Message-ID: <96019.c678715482@nixpkgs.nixlore.dev>
In-Reply-To: <96019@nixpkgs.nixlore.dev>
References: <96019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96019#issuecomment-678715482
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about turning the default true? I like having qemu configurable and as slim as possible (from experience in running it in production, you try to get the lowest amount of options to limit impact of vulnerabilities (dont bring things you dont need)).
