From: "bootstrap-prime" <bootstrap-prime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Sat, 09 Jul 2022 20:21:16 +0000
Message-ID: <179472.c1179601189@nixpkgs.nixlore.dev>
In-Reply-To: <179472@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#issuecomment-1179601189
X-GitHub-Login: bootstrap-prime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent, looks like the only thing left is failure to build on darwin. I'm not sure why bison is being built or timing out.
