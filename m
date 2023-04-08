From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcl: follow up fixes for #223317
Date: Sat, 08 Apr 2023 00:05:00 +0000
Message-ID: <225235.c1500732974@nixpkgs.nixlore.dev>
In-Reply-To: <225235@nixpkgs.nixlore.dev>
References: <225235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225235#issuecomment-1500732974
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added a note about makeBinaryWrapper

The closure will be slighy larger (945.54MB -> 945.55MB) if you use makeBinaryWrapper.
