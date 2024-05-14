From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Tue, 14 May 2024 08:38:00 +0000
Message-ID: <250382.c2109605847@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2109605847
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone been able to pinpoint the reason why would the sandbox break on Debian? There must be some form of pollution/or network request something that is breaking due to the sandboxing on Debian that we don't have on NixOS.

But pinpointing exactly what isn't easy.
