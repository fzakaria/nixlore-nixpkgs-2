From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shutter: segfaults on start
Date: Sat, 06 Nov 2021 19:14:01 +0000
Message-ID: <144448.c962497161@nixpkgs.nixlore.dev>
In-Reply-To: <144448@nixpkgs.nixlore.dev>
References: <144448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144448#issuecomment-962497161
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the shutter before i updated it didn't support taking screenshots with wayland anyways

I was assuming that was the issue, but exiting with a segfault seemed like a bug regardless.

> now it does but only the whole screen

Still getting the same error on the new version, even after deleting `~/.shutter`
