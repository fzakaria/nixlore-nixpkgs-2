From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Tue, 25 Jul 2023 11:09:46 +0000
Message-ID: <244332.c1649627610@nixpkgs.nixlore.dev>
In-Reply-To: <244332@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#issuecomment-1649627610
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this supposed to be handled by [`mkRenamedOptionModule`](https://github.com/NixOS/nixpkgs/pull/244332/files#diff-a4dd5830f8140e1bf124d34c3f83538aac66edf96bf0eb373eae8a76fc42bf5bR9)?

Ideed, quite odd that it didn't work!
