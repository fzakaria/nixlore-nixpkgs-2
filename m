From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 14:47:54 +0000
Message-ID: <161805.c1216742399@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1216742399
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm... That's pretty much what I have as well. Except, try removing the path from `uploadBucketUrl`. Mine only points to the root of the Minio installation (like `https://storage.example.com`)

Yes, that actually worked, ty!
I will add some Minio examples to their wiki)
Can you add example to option as well?
