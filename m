From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.writePython2: remove / writers.writePyPy{2,3}: init
Date: Sat, 11 Dec 2021 10:22:57 +0000
Message-ID: <150132.c991588732@nixpkgs.nixlore.dev>
In-Reply-To: <150132@nixpkgs.nixlore.dev>
References: <150132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150132#issuecomment-991588732
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~maybe we should inline the makePythonWriter function into writePython3?~~
not needed anymore since we have mutiple python writers again
