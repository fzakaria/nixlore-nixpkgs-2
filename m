From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid symlinking to /bin when building singularity containers (or warn on clashes)
Date: Tue, 14 Jul 2020 23:18:54 +0000
Message-ID: <93122.c658459104@nixpkgs.nixlore.dev>
In-Reply-To: <93122@nixpkgs.nixlore.dev>
References: <93122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93122#issuecomment-658459104
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @jbedo! I realize the masking issue isn't fixed by this, I probably should have separated out the two issues. I'll try to put together a PR in the next couple days.
