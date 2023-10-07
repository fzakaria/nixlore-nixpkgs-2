From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Sat, 07 Oct 2023 13:05:42 +0000
Message-ID: <259379.c1751708237@nixpkgs.nixlore.dev>
In-Reply-To: <259379@nixpkgs.nixlore.dev>
References: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751708237
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm reading the above correctly, this means I'm using Anki 2.1.61 from the NixOS cache.

Ok I have the same anki installed with the same hashes. Not sure what the issue could be, but it might be related to your particular config. You could try temporarily disabling overlays and or anything else which could possibly be linked?
