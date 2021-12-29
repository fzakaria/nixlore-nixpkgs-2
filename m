From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: get rid of stdenv override, fix aarch64-darwin build
Date: Wed, 29 Dec 2021 13:14:50 +0000
Message-ID: <138424.c1002589212@nixpkgs.nixlore.dev>
In-Reply-To: <138424@nixpkgs.nixlore.dev>
References: <138424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138424#issuecomment-1002589212
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working, apparently launching `Emacs` inside app bundle from terminal is a bad idea.
