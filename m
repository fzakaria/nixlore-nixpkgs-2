From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Sat, 09 Jul 2022 11:25:41 +0000
Message-ID: <180841.c1179527370@nixpkgs.nixlore.dev>
In-Reply-To: <180841@nixpkgs.nixlore.dev>
References: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-1179527370
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically it did a lot more things, and also what it did changed considerably over time. I think it is on its way out, so we should probably then just clean up the remaining expressions.
