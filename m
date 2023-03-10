From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [openssl] remove run-time dependency of perl due to c_rehash
Date: Fri, 10 Mar 2023 13:43:56 +0000
Message-ID: <219323.c1463823104@nixpkgs.nixlore.dev>
In-Reply-To: <219323@nixpkgs.nixlore.dev>
References: <219323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219323#issuecomment-1463823104
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's drop withPerl (assuming `rehash` is fully compatible)
