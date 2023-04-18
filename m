From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 18 Apr 2023 00:39:11 +0000
Message-ID: <225513.c1512280069@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1512280069
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for spamming this thread

Not at all, your feedback has been super helpful, please keep it coming if you have more!

If you want to provide an example using `buildFHSUserEnv`, maybe we can provide it in Nixpkgs for people who want to use the same workflow?

The `LOAD_PATH` thing sounds great. I just tried it and it didn't help with the precompiling issues I've been seeing--I'll have to keep playing with it a bit.
