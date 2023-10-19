From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix build with clang 16
Date: Thu, 19 Oct 2023 19:23:28 +0000
Message-ID: <253009.c1771578364@nixpkgs.nixlore.dev>
In-Reply-To: <253009@nixpkgs.nixlore.dev>
References: <253009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253009#issuecomment-1771578364
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on staging and dropped the node v18 commit. Upstream has cherry-picked the required commits to fix building with clang 16.
