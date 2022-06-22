From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: use buildcatrust build with python3Minimal
Date: Wed, 22 Jun 2022 10:35:45 +0000
Message-ID: <176291.c1162933507@nixpkgs.nixlore.dev>
In-Reply-To: <176291@nixpkgs.nixlore.dev>
References: <176291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176291#issuecomment-1162933507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed that in #173430

> [this breaks packages which override postFetch e.g. fonts](https://github.com/NixOS/nixpkgs/pull/173430#issuecomment-1139174161)

Awesome.  But why did you have to [un-fix it](https://github.com/NixOS/nixpkgs/pull/173430#issuecomment-1140634165)?
