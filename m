From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium 92.0.4515.159 crashes with wayland flags
Date: Thu, 31 Mar 2022 16:21:36 +0000
Message-ID: <137688.c1084810762@nixpkgs.nixlore.dev>
In-Reply-To: <137688@nixpkgs.nixlore.dev>
References: <137688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137688#issuecomment-1084810762
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it does, at least I'm in the same boat. But for `electron_17` with [version 17.3.1](https://github.com/electron/electron/releases/tag/v17.3.1) a fix is in sight: https://github.com/NixOS/nixpkgs/pull/166587 and upstream: https://github.com/electron/electron/pull/33499

EDIT: sorry for hijacking this issue about chromium, I guess we can close this one?
