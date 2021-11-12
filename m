From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] libreoffice*: update and fix build
Date: Fri, 12 Nov 2021 23:39:05 +0000
Message-ID: <145589.c967729331@nixpkgs.nixlore.dev>
In-Reply-To: <145589@nixpkgs.nixlore.dev>
References: <145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145589#issuecomment-967729331
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is the test failure for libreoffice-qt:

That's the exact same error as `libreoffice-fresh` without `icu = icu69`. Does the override somehow ignored for `libreoffice-qt`?
