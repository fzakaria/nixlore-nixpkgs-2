From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-lsp: use buildGoModule
Date: Tue, 07 Jun 2022 00:49:57 +0000
Message-ID: <176616.c1148078248@nixpkgs.nixlore.dev>
In-Reply-To: <176616@nixpkgs.nixlore.dev>
References: <176616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176616#issuecomment-1148078248
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want ignore `vendor` in source tree, It's better to do it in `buildGoModule`.
