From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Fri, 29 Oct 2021 22:48:15 +0000
Message-ID: <142940.c955088401@nixpkgs.nixlore.dev>
In-Reply-To: <142940@nixpkgs.nixlore.dev>
References: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940#issuecomment-955088401
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my main suggestion would be to split this into at least two pull requests:

* One pull request to introduce the `composable` versions of the functions
* Another pull request to switch existing uses over to the new version
