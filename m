From: "hyshka" <hyshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psitransfer: use buildNpmPackage
Date: Thu, 27 Jul 2023 18:55:27 +0000
Message-ID: <245426.c1654247821@nixpkgs.nixlore.dev>
In-Reply-To: <245426@nixpkgs.nixlore.dev>
References: <245426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245426#issuecomment-1654247821
X-GitHub-Login: hyshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I tested this and it appears the server runs but the built app (https://github.com/psi-4ward/psitransfer/tree/v2.1.2/app) is not available where it is expected (`./result/lib/node_modules/psitransfer/public/app/`).
