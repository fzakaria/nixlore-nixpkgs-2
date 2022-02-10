From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formula: init at 2.0
Date: Thu, 10 Feb 2022 21:58:22 +0000
Message-ID: <157626.c1035565160@nixpkgs.nixlore.dev>
In-Reply-To: <157626@nixpkgs.nixlore.dev>
References: <157626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157626#issuecomment-1035565160
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observed that `libz3` needs to be in the library path as well, so added that to the wrapper.
