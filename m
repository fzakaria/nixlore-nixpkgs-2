From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1v -> 1.1.1w
Date: Tue, 12 Sep 2023 16:42:14 +0000
Message-ID: <254574.c1716083959@nixpkgs.nixlore.dev>
In-Reply-To: <254574@nixpkgs.nixlore.dev>
References: <254574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254574#issuecomment-1716083959
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only entry in changelog is security related mentioning 
      o Fix POLY1305 MAC implementation corrupting XMM registers on Windows
        (CVE-2023-4807)

Adding the security label
