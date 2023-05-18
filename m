From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Thu, 18 May 2023 16:45:07 +0000
Message-ID: <230316.r1433066831@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#pullrequestreview-1433066831
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM as well. Does anyone have a convenient way to like... test this? I mean I'm confident it works, because the code does effectively the same thing but nicer. But still seems like someone should at least *try it* before merging :P

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
