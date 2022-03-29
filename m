From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Tue, 29 Mar 2022 04:47:56 +0000
Message-ID: <164132.c1081398644@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#issuecomment-1081398644
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Behavior is kinda weird: cat: /usr/share/ipfetch/: No such file or directory

On my system it used `find`, not `cat` 🤷‍♀️. Also I magically didn't get that error anymore at some point. All the checks did pass after all so I don't understand why you get that error.
