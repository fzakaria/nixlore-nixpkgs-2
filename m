From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Suppress deprecation warnings on darwin
Date: Thu, 04 Nov 2021 17:10:28 +0000
Message-ID: <144623.c961245903@nixpkgs.nixlore.dev>
In-Reply-To: <144623@nixpkgs.nixlore.dev>
References: <144623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144623#issuecomment-961245903
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These warnings are being shown to the wrong people anyway. It's always good for upstream developers to enable these and tackle them quickly. But for us packagers, they're irrelevant - we're just building and redistributing the package.
