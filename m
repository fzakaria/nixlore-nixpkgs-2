From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Thu, 22 Dec 2022 06:30:20 +0000
Message-ID: <207135.c1362468870@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1362468870
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should do this if it get us GCC 12, but I _also_ think we should really fix the bootstrap properly _before_ things explode again.
