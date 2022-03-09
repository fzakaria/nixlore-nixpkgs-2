From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comixcursors: longDescription renders wrong
Date: Wed, 09 Mar 2022 09:51:45 +0000
Message-ID: <162844.c1062742630@nixpkgs.nixlore.dev>
In-Reply-To: <162844@nixpkgs.nixlore.dev>
References: <162844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162844#issuecomment-1062742630
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as [nixos-search is concerned](https://github.com/NixOS/nixos-search/blob/38de95ce40f213d91e501a3f6c534d0ad005a885/src/Page/Packages.elm#L466-L468) `longDescription` is just plain text.
