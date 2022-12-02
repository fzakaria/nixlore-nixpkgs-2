From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] citrix_workspace: 22.07.0 -> 22.12.0
Date: Fri, 02 Dec 2022 14:55:18 +0000
Message-ID: <204115.c1335368913@nixpkgs.nixlore.dev>
In-Reply-To: <204115@nixpkgs.nixlore.dev>
References: <204115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204115#issuecomment-1335368913
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius No, that was just the yearly clean up ;) I guess you can still use the old versions if you want to (unless they withdrew an older version like they did with 22.07). I think you could just omit the clean up commit to avoid breaking (forcing users to upgrade) anything.
