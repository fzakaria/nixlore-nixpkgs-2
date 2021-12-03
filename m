From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Fri, 03 Dec 2021 13:14:29 +0000
Message-ID: <125363.c985509511@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-985509511
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde that's an improvement, but with it I still get (in a nice Zenity window this time):
```
Can't start ddterm - library Vte, version 2.91 not available:
Error: Requiring Vte, version 2.91: Typelib file for namespace 'Vte', version '2.91' not found

You likely need to install the package that contains the file 'Vte-2.91.typelib'
```
