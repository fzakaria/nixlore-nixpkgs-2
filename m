From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/activation/bootspec: adopt the latest specification
Date: Mon, 03 Apr 2023 15:27:47 +0000
Message-ID: <221893.c1494536383@nixpkgs.nixlore.dev>
In-Reply-To: <221893@nixpkgs.nixlore.dev>
References: <221893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221893#issuecomment-1494536383
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/rfcs/pull/125 has been merged, is it time to mark this ready for review? :)

I also believe that there was talk about making enforcement to this spec disabled by default (so as not to have Go in the closure by default). Should that be implemented here, or in a separate PR? (Or is it already implemented?)
