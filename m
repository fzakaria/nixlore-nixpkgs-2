From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-pushgateway: 1.2.0 -> 1.3.0
Date: Thu, 29 Oct 2020 23:16:51 +0000
Message-ID: <102101.c719076844@nixpkgs.nixlore.dev>
In-Reply-To: <102101@nixpkgs.nixlore.dev>
References: <102101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102101#issuecomment-719076844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prometheus test suite fails due to a thanos upgrade (#102112), but it doesn't look like pushgateway is affected.
