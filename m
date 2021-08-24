From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pympress|python-gi missing GLIBC
Date: Tue, 24 Aug 2021 02:53:19 +0000
Message-ID: <115576.c904280860@nixpkgs.nixlore.dev>
In-Reply-To: <115576@nixpkgs.nixlore.dev>
References: <115576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115576#issuecomment-904280860
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @smancill: seeing as I can't even run `--version` without getting the above error and you're not running NixOS, do you happen to have `pyobject` or `(py)?cairo` installed through pip or brew?

No, I tried in an empty container with nothing else installed.

Maybe you can try a different package that uses pycairo. I see pick-colour-picker or hamster.
