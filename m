From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Mon, 24 Oct 2022 02:25:44 +0000
Message-ID: <177273.c1288323865@nixpkgs.nixlore.dev>
In-Reply-To: <177273@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1288323865
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this is a recurring problem.

> https://github.com/NixOS/nix/issues/1537#issuecomment-378195655
> Empty regular expressions are not allowed according to the POSIX extended regex grammar
