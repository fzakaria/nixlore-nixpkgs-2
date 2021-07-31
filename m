From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Sat, 31 Jul 2021 12:52:09 +0000
Message-ID: <132074.c890343977@nixpkgs.nixlore.dev>
In-Reply-To: <132074@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#issuecomment-890343977
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other sane drivers are packaged and built separately from sane (see epkowa for example) and then you are supposed to add them to sane with hardware.sane.extraBackends.

That’s not the same as far as I can understand. Look at the code, it’s put in a different location and a different file forma.
