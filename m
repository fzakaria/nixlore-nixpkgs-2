From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent Firefox crashes: error marshalling arguments for activate (signature so): null value passed for arg 1
Date: Sat, 21 Jan 2023 02:15:21 +0000
Message-ID: <207121.c1399151322@nixpkgs.nixlore.dev>
In-Reply-To: <207121@nixpkgs.nixlore.dev>
References: <207121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207121#issuecomment-1399151322
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to optimistically close this. The nixos-unstable channel has only been updated for a few hours but I've been running 109 since then without a crash which is very statically significant for my machine. I also don't see any crashes reported for 109 yet: https://crash-stats.mozilla.org/signature/?product=Firefox&signature=libwayland-client.so.0%400xb989
