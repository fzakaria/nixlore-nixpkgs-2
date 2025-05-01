From: "bryce-hoehn" <bryce-hoehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Thu, 01 May 2025 05:35:47 +0000
Message-ID: <245915.c2844142244@nixpkgs.nixlore.dev>
In-Reply-To: <245915@nixpkgs.nixlore.dev>
References: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915#issuecomment-2844142244
X-GitHub-Login: bryce-hoehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered the same issue. Installing via pikvm and got to this screen: 

![Image](https://github.com/user-attachments/assets/a132da51-329c-4f4b-8404-cd04468247bc)

But after selecting install it just dropped me straight into a black screen. Tried all of the options in the menu to the same effect.

Reverting to 23.05 worked.
