From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm crashes on start
Date: Mon, 08 Feb 2021 05:00:44 +0000
Message-ID: <107242.c774866511@nixpkgs.nixlore.dev>
In-Reply-To: <107242@nixpkgs.nixlore.dev>
References: <107242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107242#issuecomment-774866511
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDK_BACKEND=wayland does not help.

Found an even older bug report from 2015: https://bugzilla.redhat.com/show_bug.cgi?id=1236401

Question: this is an upstream known bug. Should I close this issue? (I don't know what the protocol is in this case)
