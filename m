From: "pwall2222" <pwall2222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Thu, 14 Sep 2023 12:39:44 +0000
Message-ID: <215905.c1719375507@nixpkgs.nixlore.dev>
In-Reply-To: <215905@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#issuecomment-1719375507
X-GitHub-Login: pwall2222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to make this work but it's just imposible and I've tried everything but when trying to launch from the CLI tool itll just either not launch firefox at all without an error or launch a Vanilla firefox.
The runtime prefs.js works, but maybe the problem is with the _*.conf that prefs.js tries to call.
