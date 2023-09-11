From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: 0.1.84 -> 0.1.90
Date: Mon, 11 Sep 2023 14:41:20 +0000
Message-ID: <254314.c1714029672@nixpkgs.nixlore.dev>
In-Reply-To: <254314@nixpkgs.nixlore.dev>
References: <254314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254314#issuecomment-1714029672
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harsh Shandilya ***@***.***> writes:

>> Note that I'm not sure if it's better to override `buildGoModule` this way, or if I should just rely on `buildGo121Module` in the package itself.
>
> There doesn't seem to be a consensus for it yet, there's a mix of both so this should be fine.

Ah okay, sounds good then 👍 
-- 
Andrew Fontaine
afontaine.dev
