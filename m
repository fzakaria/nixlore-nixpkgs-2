From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Tue, 25 Jun 2024 22:34:02 +0000
Message-ID: <133021.c2190111296@nixpkgs.nixlore.dev>
In-Reply-To: <133021@nixpkgs.nixlore.dev>
References: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021#issuecomment-2190111296
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The permissions situation was at fault at least for the last reporter @boxofrox and this was reworked with the switch to tempfiles.

I'm somewhat afraid that this will turn into a "random NC upgrade issues"-thread now. @gianmarcogg03 can you please file a new bug with more details to what has happened?
