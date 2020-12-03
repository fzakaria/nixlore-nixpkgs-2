From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: fix CMake library paths for split outputs
Date: Thu, 03 Dec 2020 07:33:01 +0000
Message-ID: <103120.c737722410@nixpkgs.nixlore.dev>
In-Reply-To: <103120@nixpkgs.nixlore.dev>
References: <103120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103120#issuecomment-737722410
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ok to be applied to `pytorch` too now?

Thanks for reminding me! I somehow thought that I had already created a PR for this, but I misremembered. Should be fixed with:

https://github.com/NixOS/nixpkgs/pull/105772
