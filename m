From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Mon, 14 Mar 2022 15:14:50 +0000
Message-ID: <163482.c1066926196@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1066926196
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i3 is not relevant to this problem, but the qt5 settings are. Fix in https://github.com/NixOS/nixpkgs/pull/163608.
