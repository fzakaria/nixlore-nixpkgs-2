From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nettigo-air-monitor: 1.1.1 -> 1.2.0
Date: Sat, 13 Nov 2021 15:06:55 +0000
Message-ID: <145686.c968082841@nixpkgs.nixlore.dev>
In-Reply-To: <145686@nixpkgs.nixlore.dev>
References: <145686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145686#issuecomment-968082841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke home-assistant tests, which still relies on 1.1.1.
