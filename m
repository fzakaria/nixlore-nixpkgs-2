From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig no longer treats system-ui as an alias of sans-serif after recent updates
Date: Fri, 09 Jul 2021 23:45:47 +0000
Message-ID: <129724.c877511747@nixpkgs.nixlore.dev>
In-Reply-To: <129724@nixpkgs.nixlore.dev>
References: <129724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129724#issuecomment-877511747
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Expected behavior**
> `fc-match -s system-ui` should product the same result as `fc-match -s sans`

That seems like something that could be automatically tested.
