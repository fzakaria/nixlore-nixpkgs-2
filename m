From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyyaml: init at 5.4.1.1
Date: Fri, 14 Jan 2022 17:52:56 +0000
Message-ID: <154755.c1013334008@nixpkgs.nixlore.dev>
In-Reply-To: <154755@nixpkgs.nixlore.dev>
References: <154755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154755#issuecomment-1013334008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python maintainers agreed on Matrix that we don't want to reintroduce Pyhton 2 packages that are used during runtime. However I don't see a reason for mongodb not to be using Python 3. Feel free to open a PR changing that.
cc @bluescreen303 @offlinehacker @cstrahan
