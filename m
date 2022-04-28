From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Thu, 28 Apr 2022 19:44:22 +0000
Message-ID: <136104.c1112591117@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-1112591117
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this in the past as well and am a bit wary of mkPassword because of it (recovering from an account lockout is not fun). I'm still curious what the cause might be and if it's still an issue for others.
