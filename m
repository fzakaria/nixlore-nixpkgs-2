From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `scribus --version` crashes
Date: Tue, 11 Apr 2023 16:04:13 +0000
Message-ID: <225751.c1503681074@nixpkgs.nixlore.dev>
In-Reply-To: <225751@nixpkgs.nixlore.dev>
References: <225751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225751#issuecomment-1503681074
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, that's bad. Unfortunately I'm out of ideas here, but I suppose that some combination of env variables should trick Scribus?

Hacks aside this looks like a Scribus bug to me tbh, Scribus should handle being run headless.
