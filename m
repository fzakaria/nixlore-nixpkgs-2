From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Thu, 02 Jul 2020 20:45:23 +0000
Message-ID: <91448.c653212674@nixpkgs.nixlore.dev>
In-Reply-To: <91448@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#issuecomment-653212674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the latest unstable channel, one test seems to be failing for me: `tests/debugpy/test_exception.py::test_systemexit`. Are you able to reproduce this?

do you mind posting the failure. if it's specific to the nix sandbox, it's fine to skip it. But test failures may also indicate that something is truely broken.
