From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `openimagedenoise`
Date: Fri, 17 Feb 2023 09:04:20 +0000
Message-ID: <216580.c1434341233@nixpkgs.nixlore.dev>
In-Reply-To: <216580@nixpkgs.nixlore.dev>
References: <216580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216580#issuecomment-1434341233
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly running an outdated version of TBB. Current release is 2021.7.0, the version in unstable is 2020.3. Of course, this could be on purpose.
