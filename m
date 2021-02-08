From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynetdicom: init at 1.5.5
Date: Mon, 08 Feb 2021 17:05:05 +0000
Message-ID: <109448.c775294739@nixpkgs.nixlore.dev>
In-Reply-To: <109448@nixpkgs.nixlore.dev>
References: <109448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109448#issuecomment-775294739
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably needs __darwinAlllowLocalNetworking = true;.

Thanks, I added it but unfortunately I have no way to verify if it's working.
