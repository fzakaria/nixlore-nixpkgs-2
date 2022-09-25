From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: init
Date: Sun, 25 Sep 2022 09:23:32 +0000
Message-ID: <174975.c1257154611@nixpkgs.nixlore.dev>
In-Reply-To: <174975@nixpkgs.nixlore.dev>
References: <174975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174975#issuecomment-1257154611
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this creates a policy which prevents the settings from being overridden, which could be useful to an organisation.

There is already a module like this for Chromium so I think it makes sense to add the Firefox equivalent.
