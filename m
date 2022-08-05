From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cc-wrapper, clang-tools: move libcxx before cflags
Date: Fri, 05 Aug 2022 17:25:53 +0000
Message-ID: <169962.c1206681898@nixpkgs.nixlore.dev>
In-Reply-To: <169962@nixpkgs.nixlore.dev>
References: <169962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169962#issuecomment-1206681898
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing, @Ericson2314. @Luflosi @winterqt @midchildan do you want to take a look too?

I'd like to move this forward in some form to fix some longstanding compilation issues in some packages on OSX (such as cargo-watch and starship). If the approach seems worth a try, is the next step to rebase this onto staging? I'm committed to anything I can do to monitor and fix any breakages this might cause.
