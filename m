From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Sat, 04 Mar 2023 14:10:34 +0000
Message-ID: <211950.c1454752473@nixpkgs.nixlore.dev>
In-Reply-To: <211950@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#issuecomment-1454752473
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't know how this part of code is used.

My feeling is that ARM server world is completely ignoring 32-bit now and usually it won't work, but information about it seemed even hard to find (because it's rare to want it nowadays, I suppose, even on phone-sized devices).
