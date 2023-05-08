From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: assertions and cleanup
Date: Mon, 08 May 2023 13:47:39 +0000
Message-ID: <147462.c1538389971@nixpkgs.nixlore.dev>
In-Reply-To: <147462@nixpkgs.nixlore.dev>
References: <147462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147462#issuecomment-1538389971
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR became obsoleted by #230548. It makes boost168 the oldest boost version in nixpkgs ([link](https://github.com/NixOS/nixpkgs/tree/a30bcb5d38bd42fe125920790104d58aebb9e9b4/pkgs/development/libraries/boost)), which makes the python version assertion unnecessary.
