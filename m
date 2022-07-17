From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sun, 17 Jul 2022 20:03:52 +0000
Message-ID: <181660.c1186598423@nixpkgs.nixlore.dev>
In-Reply-To: <181660@nixpkgs.nixlore.dev>
References: <181660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660#issuecomment-1186598423
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @anoadragon453, does that look good? Just wanted your sign off before I went and squashed this.

The tests seem to run fine on macOS, except I get an `error, scancode to keycode failed to convert back` at the end. I don't get a nonzero status code though, so not sure.
