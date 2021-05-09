From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatty: init at 0.3.2
Date: Sun, 09 May 2021 19:53:14 +0000
Message-ID: <122373.c835874253@nixpkgs.nixlore.dev>
In-Reply-To: <122373@nixpkgs.nixlore.dev>
References: <122373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122373#issuecomment-835874253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Make sure not to include `purple-matrix` the native matrix support in chatty is much better.
> 
> How do I use the native one?

I had to do `dconf write /sm/puri/Chatty/experimental-features true`.
