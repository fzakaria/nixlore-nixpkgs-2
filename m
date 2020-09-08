From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Tue, 08 Sep 2020 06:12:06 +0000
Message-ID: <97388.c688640932@nixpkgs.nixlore.dev>
In-Reply-To: <97388@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#issuecomment-688640932
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  appropriate given that we don't allow for plugins themselves to be installed declaratively

That is a good remark.

In principle, one could even wrap blender themselves with a Python path like I did here.
