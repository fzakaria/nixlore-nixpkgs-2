From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "lib/types: remove loaOf"
Date: Thu, 29 Dec 2022 00:30:40 +0000
Message-ID: <208171.c1366998720@nixpkgs.nixlore.dev>
In-Reply-To: <208171@nixpkgs.nixlore.dev>
References: <208171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208171#issuecomment-1366998720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It usually is, but perhaps if the current thing is horribly broken, we may want to skip to (2) and backport it instead of waiting, but it has to be horrible to warrant that IMO. There are probably other reasons to do it differently that I'm not thinking of.
