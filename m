From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider 2020.3: can't open projects
Date: Sun, 27 Dec 2020 21:36:31 +0000
Message-ID: <106934.c751518810@nixpkgs.nixlore.dev>
In-Reply-To: <106934@nixpkgs.nixlore.dev>
References: <106934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106934#issuecomment-751518810
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep! A simple upgrade works now https://github.com/NixOS/nixpkgs/pull/107757

BTW I tried upgrading to .NET 5 as JetBrains says that's what they use now but that crashes the backend :man_shrugging:
