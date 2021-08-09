From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: add desktop item
Date: Mon, 09 Aug 2021 06:27:02 +0000
Message-ID: <111042.c894980339@nixpkgs.nixlore.dev>
In-Reply-To: <111042@nixpkgs.nixlore.dev>
References: <111042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111042#issuecomment-894980339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddelabru this PR looks good, though there are merge conflicts now. Could you address them please? BTW, tip: To avoid such merge conflicts, using 1 item per list in the arguments of `buildInputs` and in the arguments at the beginning of the expression helps a lot.
