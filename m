From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-directory: mark unbroken
Date: Wed, 20 Jul 2022 05:35:48 +0000
Message-ID: <182163.c1189848420@nixpkgs.nixlore.dev>
In-Reply-To: <182163@nixpkgs.nixlore.dev>
References: <182163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182163#issuecomment-1189848420
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Yeah, that makes sense, apologies.

> It is also possible this won't be possible to automatically backport (depending on how much `master` has differed from 22.05 by now).

I removed the label since 22.05 does not have micro version 2 of this package.
