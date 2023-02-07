From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: add libiconv to darwin builds
Date: Tue, 07 Feb 2023 00:46:42 +0000
Message-ID: <214866.c1419999141@nixpkgs.nixlore.dev>
In-Reply-To: <214866@nixpkgs.nixlore.dev>
References: <214866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214866#issuecomment-1419999141
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I was able to build ten or so of the remaining packages you removed on aarch64-darwin. Ready to merge. I think there are even a couple of open PRs trying to add libiconv, and those can be closed in favor of this change. Thanks!
