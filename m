From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5+XMonad option missing in login manager
Date: Thu, 03 Mar 2022 03:14:31 +0000
Message-ID: <150741.c1057623743@nixpkgs.nixlore.dev>
In-Reply-To: <150741@nixpkgs.nixlore.dev>
References: <150741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150741#issuecomment-1057623743
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thanks! But I'm confused... that link says that using a system-wide `.desktop` file is the preferred way to do things.

Shouldn't NixOS automatically add the appropriate `.desktop` file when enabling XMonad? As far as I know, that's what other distros do.

P.S. Since this change breaks existing user's configs (which have worked for years), this should have been mentioned in the NixOS changelog.
