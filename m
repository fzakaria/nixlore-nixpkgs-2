From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Thu, 01 Dec 2022 13:39:53 +0000
Message-ID: <198617.c1333785265@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-1333785265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds precisely like the kind of issue I was warning about. Most likely there is a mismatch between GStreamer versions. Does it happen if you install everything from the same channel and restart the computer?
