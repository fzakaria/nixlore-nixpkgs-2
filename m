From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: don't exit with code 1 on warnings
Date: Sun, 20 Nov 2022 15:41:57 +0000
Message-ID: <201969.r1187285275@nixpkgs.nixlore.dev>
In-Reply-To: <201969@nixpkgs.nixlore.dev>
References: <201969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201969#pullrequestreview-1187285275
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM in general. Not sure how easy it will be to maintain this patch in the long run, as opposed to the [wrapper approach](https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1200499837).

Reviewed-by: justinas <justinas@users.noreply.github.com>
