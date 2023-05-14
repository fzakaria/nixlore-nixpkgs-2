From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Sun, 14 May 2023 19:29:27 +0000
Message-ID: <231062.c1546982837@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1546982837
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've fixed the issue. I'm blindly handling darwin support using the builds/buildlogs of OfBorg, so this is quite a slow process for me.  Any suggestions on how to do this without a Macbook?

Maybe the darwin platform should be removed for espanso for now until someone picks up the work for MacOS again.
