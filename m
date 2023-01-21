From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: fix tests
Date: Sat, 21 Jan 2023 12:33:08 +0000
Message-ID: <211854.c1399243079@nixpkgs.nixlore.dev>
In-Reply-To: <211854@nixpkgs.nixlore.dev>
References: <211854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211854#issuecomment-1399243079
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> The tests are passing for me on master ([899f2b6](https://github.com/NixOS/nixpkgs/commit/899f2b64c2dd2c79224adf4b3719e2a19b1d7aad)) with only the patch below applied:

@NickCao that's odd, on which platform did you build buildbot ? It looks like it is only broken on ``x86_64-linux``.
