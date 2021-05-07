From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire 0.3.25 on kernel 5.11.11. No input on external usb interface Presonus 1810c.
Date: Fri, 07 May 2021 09:56:47 +0000
Message-ID: <122008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122008
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an issue with my Presonus 1810c. There is no input present in my system. Googling the problem led me out to these bugs https://bugzilla.redhat.com/show_bug.cgi?id=1954660 and https://bugzilla.redhat.com/show_bug.cgi?id=1954522

pw-dump is enclosed 
[1810c.pw.dump.txt](https://github.com/NixOS/nixpkgs/files/6440698/1810c.pw.dump.txt)

upd: I'm still able to choose Presonus 1810c as an input in Skype manually (but not able to make this choice in the system settings)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122008
