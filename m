From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: enable pam_mount when cryptHomeLuks is set
Date: Tue, 12 Jul 2022 11:41:43 +0000
Message-ID: <178431.c1181655478@nixpkgs.nixlore.dev>
In-Reply-To: <178431@nixpkgs.nixlore.dev>
References: <178431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178431#issuecomment-1181655478
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the changes to the module look good.

I haven't dealt with tests for derivations yet, but if the tests do what I think they do, then they look good.

Unfortunately you still have to find someone with commit rights to merge it for you.
