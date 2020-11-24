From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: fix build on glibc-2.32
Date: Tue, 24 Nov 2020 18:59:50 +0000
Message-ID: <104774.c733172222@nixpkgs.nixlore.dev>
In-Reply-To: <104774@nixpkgs.nixlore.dev>
References: <104774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104774#issuecomment-733172222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just fetchpatch https://github.com/SSSD/sssd/commit/fe9eeb51be06059721e873f77092b1e9ba08e6c1 its fixed upstream.
