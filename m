From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Mon, 20 Feb 2023 18:25:34 +0000
Message-ID: <216673.c1437407749@nixpkgs.nixlore.dev>
In-Reply-To: <216673@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#issuecomment-1437407749
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the standalone (jack) working.
I didn't manage to get the native (alsa/pulse) to work, but upstream has just confirmed that it is mainly a test tool for development anyway, so I just removed it.

This should be good to go now!
