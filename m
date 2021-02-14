From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Sun, 14 Feb 2021 20:32:33 +0000
Message-ID: <107838.c778837448@nixpkgs.nixlore.dev>
In-Reply-To: <107838@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#issuecomment-778837448
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we cannot use `disabledTestFiles` yet because of a bug  in that feature that we'll have to fix in a separate PR.
