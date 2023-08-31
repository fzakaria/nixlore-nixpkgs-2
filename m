From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server Docker resources missing execute permission
Date: Thu, 31 Aug 2023 13:21:20 +0000
Message-ID: <252569.c1701029380@nixpkgs.nixlore.dev>
In-Reply-To: <252569@nixpkgs.nixlore.dev>
References: <252569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252569#issuecomment-1701029380
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could provide a patch that runs the correct chmod but I'm not sure it's the correct fix as I don't understand how this issue was introduced.
