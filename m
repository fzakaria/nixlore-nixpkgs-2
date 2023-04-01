From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix test suite while avoiding libxcrypt-legacy
Date: Sat, 01 Apr 2023 11:03:23 +0000
Message-ID: <224194.c1492937357@nixpkgs.nixlore.dev>
In-Reply-To: <224194@nixpkgs.nixlore.dev>
References: <224194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224194#issuecomment-1492937357
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come up with the same approach and was about to send my solution. You were faster :-) I don't like your `sed 42i` much. I think that a proper patch would be better suited here. I'll send my to mailutils mailing list and link it here.
