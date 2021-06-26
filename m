From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Sat, 26 Jun 2021 17:15:49 +0000
Message-ID: <126285.c869031972@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-869031972
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just updated Telegram-Desktop to version 2.8.0 including it's dependencies. I wouldn't be surprised if it's still broken though. This issue might also be related to https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659191301 (packaging WebRTC in Nixpkgs is unfortunately extremely difficult, see #100062).
