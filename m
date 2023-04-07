From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Fri, 07 Apr 2023 17:21:59 +0000
Message-ID: <196067.c1500483964@nixpkgs.nixlore.dev>
In-Reply-To: <196067@nixpkgs.nixlore.dev>
References: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067#issuecomment-1500483964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding a `withGtk3` arg would make it easier to disable the dep
