From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: re-add option to control the browser backend
Date: Fri, 17 Jul 2020 08:55:12 +0000
Message-ID: <93336.c659973314@nixpkgs.nixlore.dev>
In-Reply-To: <93336@nixpkgs.nixlore.dev>
References: <93336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93336#issuecomment-659973314
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, @con-f-use you were right: something must have changed in the meanwhile and the old method didn't work anymore.
I came up with this and switching backends seems to work: when using webkit you are greeted by a really helpful document that explain the reasons for not using it.
