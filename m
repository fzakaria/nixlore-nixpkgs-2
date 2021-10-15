From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 15 Oct 2021 14:48:49 +0000
Message-ID: <141583.c944362277@nixpkgs.nixlore.dev>
In-Reply-To: <141583@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#issuecomment-944362277
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would recommend that you do `git reset --hard 7d88e70cb69e1d6c7924c88d8612bfd1b0d5e8ad` to go back to the first commit (--hard will discard the newer commits, dont use --hard if you want to keep the changes, they will be staged)
