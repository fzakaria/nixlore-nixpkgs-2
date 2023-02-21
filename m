From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parsec
Date: Tue, 21 Feb 2023 14:09:19 +0000
Message-ID: <95160.c1438558786@nixpkgs.nixlore.dev>
In-Reply-To: <95160@nixpkgs.nixlore.dev>
References: <95160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95160#issuecomment-1438558786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't used it in months now, but I was able to get it to work by installing `parsec-bin` from the unstable packages

Hmm, I tried that, but it still doesn't load up. I even went to the Arch AUR and looked at the dependencies list and made sure to grab them, hoping that would help... but it did not. And trying to launch `parsecd` from terminal does nothing.

However if I run `sudo parsecd` it returns the following:
`[D 2023-02-21 09:10:52] log: Parsec release (150-86e)`
`Bus error`
