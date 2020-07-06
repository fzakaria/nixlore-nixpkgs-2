From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ath9k: broken in 5.4.47 and later, 5.7.4, 5.7.3, 5.6.19 and others
Date: Mon, 06 Jul 2020 22:28:31 +0000
Message-ID: <92516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92516
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ath9k is as of currently completely broken in linux (5.4.47 and later, 5.7.4, 5.7.3, 5.6.19 and others) . This is being reported and discussed upstream https://bugzilla.kernel.org/show_bug.cgi?id=208251 https://lore.kernel.org/linux-wireless/87lfkff9qe.fsf@codeaurora.org/

I'm creating a bug report here just in case anyone else is puzzled by the sudden breakage, and so that we can keep an eye on it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92516
