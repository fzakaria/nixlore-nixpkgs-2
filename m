From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal: add missing wayland lib as runtime dependency
Date: Fri, 06 Jan 2023 17:59:07 +0000
Message-ID: <206737.c1373960821@nixpkgs.nixlore.dev>
In-Reply-To: <206737@nixpkgs.nixlore.dev>
References: <206737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206737#issuecomment-1373960821
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we never backported any of the `signal-desktop-beta` work; I will submit a big batch change to try and get everything

EDIT: @Mic92 can you name such changes `signal-desktop: ` so they match pname and are easier to grep for
