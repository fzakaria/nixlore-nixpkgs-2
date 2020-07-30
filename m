From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 30 Jul 2020 20:53:45 +0000
Message-ID: <92814.rc463264999@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r463264999
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,136 @@
> +---
> +title: Dart
> +author: Tad Fisher
> +date: 2020-07-09
> +---
> +

I don't think it's standard to have a header for author information. I think the docs are a "part of nixpkgs and the community" rather than owned by one individual, git will trace what contributions you made. Also , I could see this a barrier for other to contribute. If you would like to get github notifcations, you could also add yourself as a CODEOWNER.

see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md as an example
