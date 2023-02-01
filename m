From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: enable strictDeps
Date: Wed, 01 Feb 2023 06:48:48 +0000
Message-ID: <213869.c1411546471@nixpkgs.nixlore.dev>
In-Reply-To: <213869@nixpkgs.nixlore.dev>
References: <213869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213869#issuecomment-1411546471
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this on my system and cross-compilation now works again for pipewire. x86 also still works. Didn't check any deps, but will build and run the nixosTests linked in the passthru.tests (they failed?).
