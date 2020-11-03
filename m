From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Tue, 03 Nov 2020 19:48:25 +0000
Message-ID: <102306.c721340111@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-721340111
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Would it make sense to have a separate PR for changes to `apple_sdk.frameworks`? I suppose, we would want some of the authors of that code to look at your changes, but they might not be as interested in the new python packages. Also, I have a question: does this add frameworks only available beyond the 10.12 SDK?
