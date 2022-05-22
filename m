From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 10:50:03 +0000
Message-ID: <169296.c1133868519@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133868519
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of getting this in and looking through I don't see any obvious issues (but this is quite large and I just skimmed). I did see some open comments that should be processed though.

I'm in favor of doing iterative improvements after getting this in rather than trying to get this perfect in 1 go. Do try to address current comments as best as possible though.

I'd really like to see attempts to work with upstream or a nicer way to fix the cmake stuff, this looks kinda wonky and who knows what it may cause in the future.
