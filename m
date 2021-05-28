From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneko: 1.2.sakura.5 -> 1.2.hanami.6, and change upstream
Date: Fri, 28 May 2021 06:19:32 +0000
Message-ID: <124579.c850170630@nixpkgs.nixlore.dev>
In-Reply-To: <124579@nixpkgs.nixlore.dev>
References: <124579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124579#issuecomment-850170630
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while I very much appreciate the work, the license part makes this pr somewhat questionable.
I think some people might not want unfree (even if it is redistributable) software on their systems, so I think that we will want to either
* keep both the original and the new one, so ppl can choose
* or you may want to change the license of the new version to something like [gpl,mit,bsd,..] (not sure what your stance on this is)
