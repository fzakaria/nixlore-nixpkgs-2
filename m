From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gping: 1.2.6 -> 1.2.7
Date: Mon, 07 Feb 2022 10:18:10 +0000
Message-ID: <156969.c1031300340@nixpkgs.nixlore.dev>
In-Reply-To: <156969@nixpkgs.nixlore.dev>
References: <156969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156969#issuecomment-1031300340
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If OfBorg is right, this PR would break the build on darwin: [hydra.nixos.org/job/nixpkgs/trunk/gping.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/trunk/gping.x86_64-darwin)

Thanks for the heads-up, @vcunat, I had missed checking the failures. I have updated the PR and looks all green.
