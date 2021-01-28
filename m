From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] electrum: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Date: Thu, 28 Jan 2021 17:23:33 +0000
Message-ID: <99982.c769244979@nixpkgs.nixlore.dev>
In-Reply-To: <99982@nixpkgs.nixlore.dev>
References: <99982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99982#issuecomment-769244979
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/111026 . Since it's a bitcoin wallet, updates to it can be crucial, so we should backport updates to it from master.
