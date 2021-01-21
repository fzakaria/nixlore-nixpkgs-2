From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Thu, 21 Jan 2021 22:51:09 +0000
Message-ID: <108909.c764992066@nixpkgs.nixlore.dev>
In-Reply-To: <108909@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#issuecomment-764992066
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, found the issue. Only tappingDragLock was missing.

Ok, opening the PR ASAP.
