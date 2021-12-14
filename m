From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Invalid `SystemCallFilter`
Date: Tue, 14 Dec 2021 18:01:59 +0000
Message-ID: <148009.c993838511@nixpkgs.nixlore.dev>
In-Reply-To: <148009@nixpkgs.nixlore.dev>
References: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009#issuecomment-993838511
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filter `mincore` can block the detection of the presence of the kTLS module in the kernel?
