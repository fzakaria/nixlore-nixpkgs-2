From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Thu, 04 Apr 2024 12:32:28 +0000
Message-ID: <105560.c2037065991@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-2037065991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to the two good posts in the beginning, I am going to add that it is a lot easier for us if all ISO variants have the same underlying stack and as far as I know the plasma applet only really works great with wpa_supplicant.

You can always build a custom ISO with iwd instead of wpa_supplicant without much effort.

Closing as wont fox.
