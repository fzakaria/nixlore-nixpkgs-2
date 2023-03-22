From: "bfcns" <bfcns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong data type for users.users.<name>.pamMount?
Date: Wed, 22 Mar 2023 23:23:45 +0000
Message-ID: <222611.c1480379493@nixpkgs.nixlore.dev>
In-Reply-To: <222611@nixpkgs.nixlore.dev>
References: <222611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222611#issuecomment-1480379493
X-GitHub-Login: bfcns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand now, thank you. Maybe it needs more explanation, examples. security.pam.mount.extraVolumes, too.

And security.pam.mount.extraVolumes can be list of set of attributes, so would be more nixified? Just a suggestion, I might be wrong.
