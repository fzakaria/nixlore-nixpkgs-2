From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.01 -> 1.02
Date: Sat, 26 Sep 2020 12:50:57 +0000
Message-ID: <98850.c699491617@nixpkgs.nixlore.dev>
In-Reply-To: <98850@nixpkgs.nixlore.dev>
References: <98850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98850#issuecomment-699491617
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to update the `sha256` hash otherwise the old source will be fetched from NixOS' binary caches.

I note it for next time. I thought the sha256 was a constant value of the git repository.
I close this duplicate PR to only keep #98852
