From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/arion: init
Date: Thu, 28 Oct 2021 19:30:15 +0000
Message-ID: <143451.c954138101@nixpkgs.nixlore.dev>
In-Reply-To: <143451@nixpkgs.nixlore.dev>
References: <143451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143451#issuecomment-954138101
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I was hoping for the module system to be lazy enough not to encounter the IFD. I will revisit this with an updated arion / haskell-updates release process to provide the modules directly and avoid the IFD.
