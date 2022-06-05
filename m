From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-compose: default to v2
Date: Sun, 05 Jun 2022 10:03:35 +0000
Message-ID: <176217.c1146776633@nixpkgs.nixlore.dev>
In-Reply-To: <176217@nixpkgs.nixlore.dev>
References: <176217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176217#issuecomment-1146776633
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> won't work anymore after the next staging bump due to some removed dependencies

Just `ipaddress` https://github.com/NixOS/nixpkgs/pull/175518#issuecomment-1144122466 or others as well?

There's a PR for `ipaddress`: https://github.com/NixOS/nixpkgs/pull/176311
