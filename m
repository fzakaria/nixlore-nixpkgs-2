From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [openssl] remove run-time dependency of perl due to c_rehash
Date: Fri, 10 Mar 2023 16:53:38 +0000
Message-ID: <219323.c1464090731@nixpkgs.nixlore.dev>
In-Reply-To: <219323@nixpkgs.nixlore.dev>
References: <219323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219323#issuecomment-1464090731
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin removed `withPerl` and applied your improvement to the wrapper scripts
also applied the same changes to `quictls`
