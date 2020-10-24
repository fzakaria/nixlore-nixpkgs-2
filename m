From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 12:53:42 +0000
Message-ID: <101446.r516275548@nixpkgs.nixlore.dev>
In-Reply-To: <101446@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#pullrequestreview-516275548
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good and the program runs

I'm not sure about `broken`: `isDarwin` is simpler, but requires to check it the new qt landed every now and then. But I guess both are fine.

Reviewed-by: fgaz <fgaz@users.noreply.github.com>
