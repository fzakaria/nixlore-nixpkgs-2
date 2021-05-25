From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 19:47:34 +0000
Message-ID: <118348.c848212968@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#issuecomment-848212968
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to give up on this package. I only recently noticed that the built NixOS package is broken when trying to actually use it, for example with Emacs and lsp-mode. I haven't been able to figure this out, and honestly, I think it's beyond my skill as of now. Because of this, I don't think it's worth it for me to continue trying for now.
Maybe sometime in the future I'll try again, or when NixOS gains some tooling for handling Gradle a bit better.
