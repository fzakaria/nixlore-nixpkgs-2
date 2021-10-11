From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver-text command missing
Date: Mon, 11 Oct 2021 08:12:32 +0000
Message-ID: <141183.c939793440@nixpkgs.nixlore.dev>
In-Reply-To: <141183@nixpkgs.nixlore.dev>
References: <141183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141183#issuecomment-939793440
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed it seems to work fine in the previewer application that comes with xscreensaver `xscreensaver-demo`.
E.g.:
 ![image](https://user-images.githubusercontent.com/1719781/136755144-8967215a-7a1f-40fd-b047-641a4e3c8142.png)

The same screensaver does not work though, when it starts "on it's own" after some idle time. The text then only reads `xscreensaver-text: command not found`

Not sure what the difference is.
