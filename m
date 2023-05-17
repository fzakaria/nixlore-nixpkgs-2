From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: Correct license
Date: Wed, 17 May 2023 20:59:50 +0000
Message-ID: <230802.c1552077262@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802#issuecomment-1552077262
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, the license is good: the SSPL part of mutagen is only built if `mutagensspl` is passed to `tags`.

I am open for another PR building that part: would you like to do that?
