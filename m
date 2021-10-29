From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: strip debug symbols (closure size)
Date: Fri, 29 Oct 2021 01:03:36 +0000
Message-ID: <141942.c954330260@nixpkgs.nixlore.dev>
In-Reply-To: <141942@nixpkgs.nixlore.dev>
References: <141942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141942#issuecomment-954330260
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strip should be present, if it's not, then that's more of an issue with pkgsCross.
