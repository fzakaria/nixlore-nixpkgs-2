From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add patch disallowing compressed signatures and certificates
Date: Thu, 07 Jul 2022 08:34:13 +0000
Message-ID: <180336.c1177253325@nixpkgs.nixlore.dev>
In-Reply-To: <180336@nixpkgs.nixlore.dev>
References: <180336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180336#issuecomment-1177253325
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch broke tests of `gpgme` and thus many builds.

Ok, would need to look into the test and see if it can be skipped. Unfortunately, I can't work on this today :-/
