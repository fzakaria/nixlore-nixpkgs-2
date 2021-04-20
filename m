From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade 6.8.0 fails to build on MacOs (darwin)
Date: Tue, 20 Apr 2021 01:31:42 +0000
Message-ID: <119866.c822904125@nixpkgs.nixlore.dev>
In-Reply-To: <119866@nixpkgs.nixlore.dev>
References: <119866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119866#issuecomment-822904125
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running into this for a while. I seem to have the same issue if I try to override it to use `6.7.0`.

I did find these issues on `mac-notification-sys`:
• https://github.com/h4llow3En/mac-notification-sys/issues/28
• https://github.com/h4llow3En/mac-notification-sys/issues/27

That seems related, but the mentioned fix didn't seem to help in my situation.
