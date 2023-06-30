From: "alxsimon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Fri, 30 Jun 2023 17:17:09 +0000
Message-ID: <240183.c1614947682@nixpkgs.nixlore.dev>
In-Reply-To: <240183@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#issuecomment-1614947682
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deactivated the tests for tskit, I think this will do for now.
The reason is that tests are not included in the Pypi but the source install from GitHub is too complex for me to handle right now.
I can revise that either when I convince the upstream to include tests in Pypi or when I manage to understand more complex install.
