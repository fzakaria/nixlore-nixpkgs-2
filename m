From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: don't error out if the directory inside the archive starts with a "."
Date: Thu, 15 Dec 2022 23:17:20 +0000
Message-ID: <191355.c1353836403@nixpkgs.nixlore.dev>
In-Reply-To: <191355@nixpkgs.nixlore.dev>
References: <191355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191355#issuecomment-1353836403
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a test failure https://github.com/NixOS/nixpkgs/pull/191355/checks?check_run_id=10124654155
