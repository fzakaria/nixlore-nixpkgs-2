From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove superfluous sha256:, convert hash = "sha256:..." to sha256 = "sha256:..."
Date: Fri, 24 Sep 2021 13:51:49 +0000
Message-ID: <139171.c926641713@nixpkgs.nixlore.dev>
In-Reply-To: <139171@nixpkgs.nixlore.dev>
References: <139171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139171#issuecomment-926641713
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, I'll stop adding new `sha256:` prefixes. But it should be documented somewhere that these are not wanted if you want to have more people doing the same.
