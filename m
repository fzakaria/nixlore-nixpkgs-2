From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.coc-diagnostic: init at 0.9.0
Date: Sat, 17 Oct 2020 15:42:03 +0000
Message-ID: <100822.c711032116@nixpkgs.nixlore.dev>
In-Reply-To: <100822@nixpkgs.nixlore.dev>
References: <100822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100822#issuecomment-711032116
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I followed the instructions in the nodePackges readme, but isn't it a bit odd that to add this package I end up updating all the node packages?

this is done so that the node packages can be "shared" with other packages which also use node packages
