From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-39 -> 7.1.0.43
Date: Sat, 16 Jul 2022 23:30:09 +0000
Message-ID: <181120.c1186335394@nixpkgs.nixlore.dev>
In-Reply-To: <181120@nixpkgs.nixlore.dev>
References: <181120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181120#issuecomment-1186335394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `imagemagick.passthru.tests`; fix is https://github.com/NixOS/nixpkgs/pull/181776.
