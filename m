From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Segmentation fault after update
Date: Thu, 10 Sep 2020 14:28:11 +0000
Message-ID: <97443.c690326642@nixpkgs.nixlore.dev>
In-Reply-To: <97443@nixpkgs.nixlore.dev>
References: <97443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97443#issuecomment-690326642
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would try updating to https://github.com/NixOS/nixpkgs/pull/97441 and deleting `~/.cache/fontconfig`.
