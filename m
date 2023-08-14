From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales (LC_MESSAGES) aren't working for certain packages
Date: Mon, 14 Aug 2023 02:30:50 +0000
Message-ID: <249010.c1676584171@nixpkgs.nixlore.dev>
In-Reply-To: <249010@nixpkgs.nixlore.dev>
References: <249010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249010#issuecomment-1676584171
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this may be an issue with programs that use gettext with po/mo files?
