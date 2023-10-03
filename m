From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 10.114.26-2 -> 10.118.5-2
Date: Tue, 03 Oct 2023 05:56:07 +0000
Message-ID: <258429.c1744258518@nixpkgs.nixlore.dev>
In-Reply-To: <258429@nixpkgs.nixlore.dev>
References: <258429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258429#issuecomment-1744258518
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a possibility of having the version be tracked automatically since I think the main changes required for the nixpkgs source is to update the version number and SHA256 value?

Yes, that is possible with an update script. For that we will need some API to determine the latest version.
