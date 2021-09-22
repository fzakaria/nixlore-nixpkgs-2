From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks with `DBusActivatable=true` fail to start through menu
Date: Wed, 22 Sep 2021 19:19:42 +0000
Message-ID: <138956.c925242993@nixpkgs.nixlore.dev>
In-Reply-To: <138956@nixpkgs.nixlore.dev>
References: <138956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-925242993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try adding the path to `services.dbus.packages`?
