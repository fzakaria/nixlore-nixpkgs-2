From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glaxnimate
Date: Mon, 09 Jan 2023 18:23:25 +0000
Message-ID: <208707.c1376066120@nixpkgs.nixlore.dev>
In-Reply-To: <208707@nixpkgs.nixlore.dev>
References: <208707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1376066120
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give more details on how to reproduce? I can't see this error. Do I have to do anything special to trigger it?

@turion It happened when launching `kdenlive` for the first time i.e. without config files in my home directory. Then it apparently registered that i acknowledged the message and didn't show it again. It was a message window that had to be acknowledged with "ok" or something like that. No fatal error, just an information.

I think that `kdenlive` is working correctly in this regard and that i shouldn't file an issue about that.
