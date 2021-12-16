From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin: can't install, depends on outdated openssl version
Date: Thu, 16 Dec 2021 04:31:56 +0000
Message-ID: <150842.c995430699@nixpkgs.nixlore.dev>
In-Reply-To: <150842@nixpkgs.nixlore.dev>
References: <150842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150842#issuecomment-995430699
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgadmin3 itself is outdated and unmaintained. Unfortunately, pgadmin 4 is completely different software even harder to package, see https://github.com/NixOS/nixpkgs/issues/33103
