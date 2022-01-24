From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto Fonts CJK fails to build
Date: Mon, 24 Jan 2022 03:22:23 +0000
Message-ID: <156180.c1019678936@nixpkgs.nixlore.dev>
In-Reply-To: <156180@nixpkgs.nixlore.dev>
References: <156180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156180#issuecomment-1019678936
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this https://github.com/NixOS/nixpkgs/pull/135881 merged, this kind of problems can be largely solved by using `sparseCheckout`.
