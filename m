From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3.5.3 -> 3.5.4
Date: Mon, 29 Jun 2020 11:52:26 +0000
Message-ID: <91398.c651066058@nixpkgs.nixlore.dev>
In-Reply-To: <91398@nixpkgs.nixlore.dev>
References: <91398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91398#issuecomment-651066058
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I cannot reproduce the error. Can you give some more details please.

Sorry, this is just what `nixpkgs-review` says. I checked and the actual error is that the Oracle Java SDK is unfree and that I should download it manually, so may not be an error. (But the `nixpkgs-review` that I kicked off posts the result on the PR even then).

So I didn't actually manage to test :) and am happy if it works for you / @danieldk.
