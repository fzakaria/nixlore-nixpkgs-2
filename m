From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix darwin-specific remove-systemconfiguration-dep patch
Date: Thu, 07 Apr 2022 14:38:54 +0000
Message-ID: <167671.c1091823268@nixpkgs.nixlore.dev>
In-Reply-To: <167671@nixpkgs.nixlore.dev>
References: <167671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167671#issuecomment-1091823268
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin Would you like me to add cmake to the skip list?

i checked and the previous cmake update was done by r-ryantm too https://github.com/NixOS/nixpkgs/pull/162908

i assumed that cmake updates would be more complicated

probably only the major and minor version updates need changes

don't add cmake to the skiplist
