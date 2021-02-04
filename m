From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimacs: don't assume vimPackage has a version attribute
Date: Thu, 04 Feb 2021 22:47:22 +0000
Message-ID: <111961.c773653612@nixpkgs.nixlore.dev>
In-Reply-To: <111961@nixpkgs.nixlore.dev>
References: <111961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111961#issuecomment-773653612
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is to say, `vimacs` produces the exact same derivation with this PR as without it in the absence of overlays or `packageOverrides`.
