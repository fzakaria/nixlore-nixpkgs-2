From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.pygls: 0.13.0 -> 1.0.0
Date: Wed, 18 Jan 2023 15:38:24 +0000
Message-ID: <204457.c1387269593@nixpkgs.nixlore.dev>
In-Reply-To: <204457@nixpkgs.nixlore.dev>
References: <204457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204457#issuecomment-1387269593
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there an update on this PR?
jedi-language-server upstream has been updated, which many of the build failures rely on. (cmake-language-server seems to use pygls, so I am not sure how the state there is, and vimPlugins.YouCompleteMe seems to be deprecated)
