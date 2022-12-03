From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.28.0 -> 2.28.1
Date: Sat, 03 Dec 2022 12:01:11 +0000
Message-ID: <204184.c1336144756@nixpkgs.nixlore.dev>
In-Reply-To: <204184@nixpkgs.nixlore.dev>
References: <204184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204184#issuecomment-1336144756
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have an explicit version check: https://github.com/JuliaLang/julia/blob/cee0a0494c70208b6cd5a32ccdf75d954a429870/stdlib/MbedTLS_jll/test/runtests.jl#L9 :cry: 

I'm taking a look to patch this
