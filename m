From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: add llvmPackages_16
Date: Fri, 31 Mar 2023 12:51:52 +0000
Message-ID: <221736.c1491880366@nixpkgs.nixlore.dev>
In-Reply-To: <221736@nixpkgs.nixlore.dev>
References: <221736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221736#issuecomment-1491880366
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's https://github.com/NixOS/nixpkgs/pull/223282 now :)

We also really need LLVM 16 ASAP as it seems to be required for Chromium 113 (https://github.com/NixOS/nixpkgs/issues/213862#issuecomment-1465043581) that will be released on 2023-05-02.

cc the `llvm` team: @dtzWill @Ericson2314 @lovek323 @primeos @alyssais @RaitoBezarius @rrbutani @sternenseemann
