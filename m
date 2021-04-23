From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Fri, 23 Apr 2021 17:08:50 +0000
Message-ID: <102512.c825795978@nixpkgs.nixlore.dev>
In-Reply-To: <102512@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#issuecomment-825795978
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've updated the commit to use ${version} in all places appropriate and the major version ${major} everywhere else.

@petabyteboy this has been tested on hardware and been verified to work.
