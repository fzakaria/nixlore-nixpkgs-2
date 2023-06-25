From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sun, 25 Jun 2023 00:32:38 +0000
Message-ID: <225513.c1605793238@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1605793238
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I figured out the Julia 1.9 issue. It seems to be fixed, if anyone could do some final testing of 1.9 that would be great (@benneti ?)

I also squashed everything into a single commit and rebased on master, hopefully that's what you had in mind @SuperSandro2000 .

This should be about ready to go!
