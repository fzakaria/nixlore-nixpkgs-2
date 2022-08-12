From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scalapack: add darwin support
Date: Fri, 12 Aug 2022 07:53:45 +0000
Message-ID: <186209.c1212833630@nixpkgs.nixlore.dev>
In-Reply-To: <186209@nixpkgs.nixlore.dev>
References: <186209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186209#issuecomment-1212833630
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build completely, but couldn't finish the tests on intel darwin. They ended up hanging for over 20min on the test 69 (can't get the test name once it's finished).
