From: "ritiek" <ritiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 23 Oct 2024 21:24:21 +0000
Message-ID: <180872.c2433491958@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2433491958
X-GitHub-Login: ritiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This appears to of broken `identity`, in other words you can only use secrets for `password`. I cant put wireless stuff in my config without exposing details id rather not

Do we have a resolution for this? I have a similar concern. I'd like to not publish my SSID.
