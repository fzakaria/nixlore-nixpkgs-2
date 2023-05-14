From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud no longer appears when loading games
Date: Sun, 14 May 2023 15:43:49 +0000
Message-ID: <230978.c1546928031@nixpkgs.nixlore.dev>
In-Reply-To: <230978@nixpkgs.nixlore.dev>
References: <230978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230978#issuecomment-1546928031
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what are we going to do? Especially w.r.t. 23.05 being around the door. I don't think we should ship a broken mangohud in 23.05.

Honestly, I think https://github.com/NixOS/nixpkgs/pull/228870 should have probably not made it to master before branch-off. (Eventhough it was technically merged a few dasy before breaking changes were restricted.)
