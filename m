From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: update link in docs
Date: Fri, 16 Oct 2020 19:41:11 +0000
Message-ID: <93794.c710498222@nixpkgs.nixlore.dev>
In-Reply-To: <93794@nixpkgs.nixlore.dev>
References: <93794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93794#issuecomment-710498222
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct link is https://cloud.google.com/docs/chrome-enterprise/policies/?policy=ExtensionInstallForcelist without the extra `">ExtensionInstallForcelist`.

The argument `?policy=ExtensionInstallForcelist` opens the appropriate policy description. The link without arguments just displays a list of all policy options.

I am using Chromium Version 85.0.4183.121 (Developer Build) (64-bit) and it seems to render fine. What browser are you using?
