From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube: use redis.servers
Date: Thu, 19 May 2022 19:26:14 +0000
Message-ID: <173664.c1132115715@nixpkgs.nixlore.dev>
In-Reply-To: <173664@nixpkgs.nixlore.dev>
References: <173664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173664#issuecomment-1132115715
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the migration would need to be done using `stateVersion` (except if this is not in stable yet but I think it is)
