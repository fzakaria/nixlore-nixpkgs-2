From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Switchboard Screen Time & Limits Plug
Date: Tue, 12 Oct 2021 12:13:30 +0000
Message-ID: <138422.c940955509@nixpkgs.nixlore.dev>
In-Reply-To: <138422@nixpkgs.nixlore.dev>
References: <138422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138422#issuecomment-940955509
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: The service does not actually let me limit the internet time, so i have created a NixOS module for that.

https://codeberg.org/davidak/nixos-config/src/commit/9f9f863d8df0479f941f46fde6980d784fbcd0ac/modules/disable-internet-at-night
