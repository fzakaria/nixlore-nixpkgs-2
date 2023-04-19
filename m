From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 112.0+ crashes on Wayland with scaling
Date: Wed, 19 Apr 2023 11:12:03 +0000
Message-ID: <226539.c1514551356@nixpkgs.nixlore.dev>
In-Reply-To: <226539@nixpkgs.nixlore.dev>
References: <226539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226539#issuecomment-1514551356
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the suggestion in the linked bugzilla report I've been running nightly and it hasn't crashed yet.

Looking through the linked regression it looks like this will be fixed in firefox 113:
> status-firefox113: --- → fixed
https://bugzilla.mozilla.org/show_bug.cgi?id=1803016#c19
