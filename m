From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Sun, 03 Apr 2022 18:27:53 +0000
Message-ID: <167025.c1086923231@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1086923231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python is currently in a good state. We're doing regular package set updates and have one more cycle in #166489 that we'll hopefully get into the next staging cycle.

PyPy3 currently fails to build due to a regression after the zlib update. #167115
