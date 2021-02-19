From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/x11: Respect XCOMPOSECACHE/XDG_DATA_HOME if set in xsession-wrapper
Date: Fri, 19 Feb 2021 11:16:31 +0000
Message-ID: <95019.c782010563@nixpkgs.nixlore.dev>
In-Reply-To: <95019@nixpkgs.nixlore.dev>
References: <95019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95019#issuecomment-782010563
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a single data point: I've been using this as a module override in my config since I started working on the PR and it Works For Me.
