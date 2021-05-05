From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Wed, 05 May 2021 11:12:37 +0000
Message-ID: <96199.c832605891@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-832605891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, is it more important to have it running correctly under NixOS, or to have an upstream-compatible fix?

I think the upstream compatible idea I suggested should be useful also for OSs such as Guix and users as well. In anycase, the behavior of the program should be modified via a patch as I see it.
