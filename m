From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.sentry-sdk` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 19:27:32 +0000
Message-ID: <169130.c1101690539@nixpkgs.nixlore.dev>
In-Reply-To: <169130@nixpkgs.nixlore.dev>
References: <169130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169130#issuecomment-1101690539
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to bisect this atm, but it's a truly massive undertaking since there's hundreds of commits between current master and the last successful build... plus there's lots of other irrelevant failures :/
