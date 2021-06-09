From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS v27 segfaults on start
Date: Wed, 09 Jun 2021 22:35:23 +0000
Message-ID: <126410.c858145856@nixpkgs.nixlore.dev>
In-Reply-To: <126410@nixpkgs.nixlore.dev>
References: <126410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126410#issuecomment-858145856
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the issue is but removing a scene that had a browser embed in it stopped the crash. (I tried it because libcef is chrome).
