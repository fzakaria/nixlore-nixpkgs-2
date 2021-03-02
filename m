From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail-gtk3: re-enable fancy plugin
Date: Tue, 02 Mar 2021 18:20:04 +0000
Message-ID: <114871.c789111811@nixpkgs.nixlore.dev>
In-Reply-To: <114871@nixpkgs.nixlore.dev>
References: <114871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114871#issuecomment-789111811
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to #86030 "The Claws Mail fancy (webkit) plugin has been deprecated for security reasons", I assume that only applies to the gtk2 version? I'm not overly familiar with the whole webkit+toolkit situation, tbh.

Edit: Seems like this is [webkitgtk](https://webkitgtk.org/), which seems alive enough.
