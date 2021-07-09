From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: Fix cross-compile regression from c99c499
Date: Fri, 09 Jul 2021 16:42:20 +0000
Message-ID: <117053.c877315822@nixpkgs.nixlore.dev>
In-Reply-To: <117053@nixpkgs.nixlore.dev>
References: <117053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117053#issuecomment-877315822
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openssh/openssh-portable/commit/32dd2daa56c294e40ff7efea482c9eac536d8cbb the underlying issue is now fixed, so we can depend on kerberos normally next release.
