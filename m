From: "mrshmllow" <mrshmllow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 02 Oct 2024 01:17:48 +0000
Message-ID: <180872.c2387452336@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2387452336
X-GitHub-Login: mrshmllow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to of broken `identity`, in other words you can only use secrets for `password`. I cant put wireless stuff in my config without exposing details id rather not
