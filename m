From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash_5 fails on hydra but succeeds locally
Date: Sun, 21 Mar 2021 11:00:54 +0000
Message-ID: <115177.c803554918@nixpkgs.nixlore.dev>
In-Reply-To: <115177@nixpkgs.nixlore.dev>
References: <115177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115177#issuecomment-803554918
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be cool if we could tell `patch` to fail rather than warn when the timestamps don't match, but it looks like that isn't possible right now (https://savannah.gnu.org/bugs/index.php?60266)
