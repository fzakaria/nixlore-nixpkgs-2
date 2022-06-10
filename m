From: "LEv145" <LEv145@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with rtkit daemon
Date: Fri, 10 Jun 2022 20:40:43 +0000
Message-ID: <176800.c1152723306@nixpkgs.nixlore.dev>
In-Reply-To: <176800@nixpkgs.nixlore.dev>
References: <176800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176800#issuecomment-1152723306
X-GitHub-Login: LEv145
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, strange, but it stopped working again, the service sometimes just stops working for no reason, and then the sound falls off

![изображение](https://user-images.githubusercontent.com/40071054/173146340-9ca32f54-acec-4da7-89ed-0f18ee6f8d1f.png)

It looks like this: https://bugs.launchpad.net/ubuntu/+source/rtkit/+bug/1871543

Although the sound in KDE can work even when `rtkit` is not working, but they are usually cut off together
