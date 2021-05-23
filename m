From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: Remove default java.library.path
Date: Sun, 23 May 2021 16:01:52 +0000
Message-ID: <123708.c846585855@nixpkgs.nixlore.dev>
In-Reply-To: <123708@nixpkgs.nixlore.dev>
References: <123708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123708#issuecomment-846585855
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for looking at it.
I feel fairly confident this is the right approach to help guarantee hermeticness for the JDK platform.
I'm just a bit shy here on pulling the gun because the JDK is so pervasive.

I would appreciate another +1 from another JDK maintainer.
