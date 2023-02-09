From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyvmomi: 8.0.0.1.1 -> 8.0.0.1.2
Date: Thu, 09 Feb 2023 08:25:44 +0000
Message-ID: <206668.c1423807151@nixpkgs.nixlore.dev>
In-Reply-To: <206668@nixpkgs.nixlore.dev>
References: <206668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206668#issuecomment-1423807151
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cot requires pyvmomi>=5.5.0.2014.1, and already fails on master, so should be fine.
