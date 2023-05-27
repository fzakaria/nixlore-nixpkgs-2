From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Sat, 27 May 2023 11:34:51 +0000
Message-ID: <232075.c1565360454@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1565360454
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demoted `bigsearcher` mirror to help `fetch` succeed. Would be even nicer if fetch tried next URL automatically, but this workaround should do for the time being.
