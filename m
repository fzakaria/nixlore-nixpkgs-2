From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rrsync: change perl script to python script
Date: Sat, 05 Nov 2022 18:46:57 +0000
Message-ID: <181139.c1304609640@nixpkgs.nixlore.dev>
In-Reply-To: <181139@nixpkgs.nixlore.dev>
References: <181139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181139#issuecomment-1304609640
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be ported to stable since rrsync was updated to 3.2.5 there and fails with `/usr/bin/env: ‘python3’: No such file or directory`.
