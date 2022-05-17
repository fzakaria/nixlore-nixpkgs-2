From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Tue, 17 May 2022 10:31:05 +0000
Message-ID: <171177.c1128700156@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1128700156
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got an eval diff that contains only revert of this PR, so that should be a good reference for what broke: https://hydra.nixos.org/eval/1762195#tabs-now-succeed
