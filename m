From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Sat, 05 Mar 2022 13:44:08 +0000
Message-ID: <162538.c1059767637@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#issuecomment-1059767637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I think I prefer rebases because they create less noise in our commit history and we can fixup broken commits instead of piling on new git objects. In these large batch update scenarios meaningful commit signing isn't really realistic anyway.
