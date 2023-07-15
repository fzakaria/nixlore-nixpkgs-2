From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensycl: init at 0.9.4
Date: Sat, 15 Jul 2023 18:41:36 +0000
Message-ID: <236274.c1636853340@nixpkgs.nixlore.dev>
In-Reply-To: <236274@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274#issuecomment-1636853340
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have expected it to work on macos, since they have some fixed issues about it... That said, I don't know how I could test that myself (and it looks like pkgsCross doesn't support it?). It apparently builds for darwin on aarch64 though? That's odd...
