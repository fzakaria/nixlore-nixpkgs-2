From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autokey does not work on KDE
Date: Wed, 15 Sep 2021 01:19:49 +0000
Message-ID: <137417.c919623338@nixpkgs.nixlore.dev>
In-Reply-To: <137417@nixpkgs.nixlore.dev>
References: <137417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137417#issuecomment-919623338
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autokey qt was hard to get working so I chose to delete it during the build

the gtk should work since 
https://github.com/NixOS/nixpkgs/pull/131165
This pr and I also updated autokey in it
