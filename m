From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.13p3 -> 1.9.14p3
Date: Tue, 25 Jul 2023 21:27:11 +0000
Message-ID: <240681.c1650585182@nixpkgs.nixlore.dev>
In-Reply-To: <240681@nixpkgs.nixlore.dev>
References: <240681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240681#issuecomment-1650585182
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I managed to track it down to a reproducible upstream bug, filed https://bugzilla.sudo.ws/show_bug.cgi?id=1056
