From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: add 3.3.x and remove 3.1.x
Date: Tue, 04 May 2021 11:41:06 +0000
Message-ID: <121644.c831877178@nixpkgs.nixlore.dev>
In-Reply-To: <121644@nixpkgs.nixlore.dev>
References: <121644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121644#issuecomment-831877178
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `wasm-pack` needs LibreSSL 3.2.x until the `openssl-sys` crate gains LibreSSL 3.3.3 (and later) support.
