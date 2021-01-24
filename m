From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usbmuxd on unstable has libinput errors
Date: Sun, 24 Jan 2021 17:54:31 +0000
Message-ID: <110260.c766402703@nixpkgs.nixlore.dev>
In-Reply-To: <110260@nixpkgs.nixlore.dev>
References: <110260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110260#issuecomment-766402703
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the libusb issue, building libusb from master solved the issue.
