From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Thu, 02 Jul 2020 18:52:13 +0000
Message-ID: <92081.c653168858@nixpkgs.nixlore.dev>
In-Reply-To: <92081@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#issuecomment-653168858
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh should be just another dummy variable in the `read` command, so yes … I don't know how to make it emit arguments though, because I'm not aware of a module name that produces arguments …
