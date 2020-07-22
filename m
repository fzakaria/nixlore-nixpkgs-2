From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writers.writePython3: created script fails to run on MacOS
Date: Wed, 22 Jul 2020 11:06:34 +0000
Message-ID: <93609.c662391616@nixpkgs.nixlore.dev>
In-Reply-To: <93609@nixpkgs.nixlore.dev>
References: <93609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93609#issuecomment-662391616
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that seems quite sad. Sadly I'm not able to reproduce it since I have to working MacOS installation. Did this work in the past for you? Or is it generally broken?
I guess there is also no harm in switching from a shebang to a shell wrapper script, I'm just not sure how to test it :D
