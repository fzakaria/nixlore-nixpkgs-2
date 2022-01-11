From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Tue, 11 Jan 2022 03:37:43 +0000
Message-ID: <153540.c1009569981@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1009569981
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TBH I think novnc can be packaged the exact same way fluidd was. This installation makes it more tangible to an end user.
Cann you do this?

P.S.: reading the novnc docs, I noticed that the library can be installed via node-packages. However, Nixpkgs do not install Node packages unless necessary.
