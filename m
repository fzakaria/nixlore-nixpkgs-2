From: "rdk31" <rdk31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb-compass: segmentation fault (core dumped)
Date: Wed, 03 Aug 2022 14:01:39 +0000
Message-ID: <185011.c1203992688@nixpkgs.nixlore.dev>
In-Reply-To: <185011@nixpkgs.nixlore.dev>
References: <185011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185011#issuecomment-1203992688
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running it once with xorg it works now on wayland (I tried cleaning .config before and it didn't change anything). I also had issues with gnome-keyring and I finally got it to work so I'm really not so sure if it's actually related to xorg/wayland. Anyway, it works now and I'm just making this comment for anyone who stumbles upon this issue. Thanks for help and please close the issue.
