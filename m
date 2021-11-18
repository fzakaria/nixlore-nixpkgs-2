From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix / update LLVM deactivation if NCG is available
Date: Thu, 18 Nov 2021 22:23:27 +0000
Message-ID: <146493.c973322015@nixpkgs.nixlore.dev>
In-Reply-To: <146493@nixpkgs.nixlore.dev>
References: <146493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146493#issuecomment-973322015
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. It took me far too long to understand what this does.^^ `lib.any lib.id` should be forbidden by the Geneva convention. But whatever …
