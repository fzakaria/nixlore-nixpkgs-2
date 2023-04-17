From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Mon, 17 Apr 2023 06:02:53 +0000
Message-ID: <226346.c1510752974@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510752974
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If possible, some way to build this into the service would be much appreciated and would help alleviate this "gotcha" :)

I'll try to add it as an extra option "libinputQuirks = true" or something like that. Sometimes I also suffer without `DisableWhileTyping`.
