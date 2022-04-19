From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Tue, 19 Apr 2022 15:37:05 +0000
Message-ID: <169343.c1102801224@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1102801224
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be a no-op in non static compilation cases.
