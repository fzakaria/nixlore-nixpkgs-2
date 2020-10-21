From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcsvc-proto: fix cross-compilation
Date: Wed, 21 Oct 2020 18:44:53 +0000
Message-ID: <101234.c713797589@nixpkgs.nixlore.dev>
In-Reply-To: <101234@nixpkgs.nixlore.dev>
References: <101234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101234#issuecomment-713797589
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a fix. Also verified that the generated headers under `result/include/rpcsvc` were the same between the native and cross-compiled version.
