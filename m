From: "bitonic" <bitonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica stuck on initialization
Date: Sun, 13 Feb 2022 19:04:29 +0000
Message-ID: <135068.c1038353127@nixpkgs.nixlore.dev>
In-Reply-To: <135068@nixpkgs.nixlore.dev>
References: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068#issuecomment-1038353127
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler this is my change: https://gist.github.com/bitonic/75db0139605839706b346ca7f43ef308 , see post above. Apparently @armeenm also fixed it in a different way, although my python version is much faster. In fact I'm tempted to just replace autoPatchelf with that version, if I have the time.
