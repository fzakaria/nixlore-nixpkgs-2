From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Mon, 01 Mar 2021 17:41:03 +0000
Message-ID: <97365.c788137409@nixpkgs.nixlore.dev>
In-Reply-To: <97365@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#issuecomment-788137409
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to see this package included. What can be done to fix it up? One thing is, I notice it doesn't build unless I also include `appimagekit`, which provides the `desktop-file-validate' binary it needs. 

But then it seems to give lots of errors while running it, so I'm not sure what's going on here.
