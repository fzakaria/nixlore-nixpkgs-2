From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Mon, 09 Aug 2021 14:07:22 +0000
Message-ID: <128262.c895254094@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#issuecomment-895254094
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any specific advice but have a look at https://github.com/NixOS/nixpkgs/pull/114162 for reference - it's another dotnet application from AWS, also packaged as deb, so they probably have roughly the same dependencies, probably need similar workarounds, etc.
