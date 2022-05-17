From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update ly to 0.5.0
Date: Tue, 17 May 2022 02:15:31 +0000
Message-ID: <150515.c1128328125@nixpkgs.nixlore.dev>
In-Reply-To: <150515@nixpkgs.nixlore.dev>
References: <150515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150515#issuecomment-1128328125
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm root can access Enlightenment if I write the `.xinitrc` and on `ly` I use the xinitrc option. Not completely sure if I need to enable something to allow the access to the virtual console for any user (as it doesn't have permissions).
