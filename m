From: "pulsation" <pulsation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klog: init at 1.3.2
Date: Wed, 04 Nov 2020 19:42:04 +0000
Message-ID: <102669.c721936111@nixpkgs.nixlore.dev>
In-Reply-To: <102669@nixpkgs.nixlore.dev>
References: <102669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102669#issuecomment-721936111
X-GitHub-Login: pulsation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @SuperSandro2000 , thanks for your review.

Sorry - unfortunately I couldn't reproduce the problem you encountered yet, so this PR will be marked as a draft for now. Here is the output of `nixpkgs-review pr 102669` in case it could be useful : https://gist.github.com/pulsation/fe1c0967f545f783b909def7d7df6bd8

Some qt5 applications such as https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/mindforger don't seem to require any special though, but I'll continue investigating.
