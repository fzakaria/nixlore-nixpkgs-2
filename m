From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: patch client path used in smb share
Date: Tue, 26 Apr 2022 04:52:48 +0000
Message-ID: <92378.c1109341988@nixpkgs.nixlore.dev>
In-Reply-To: <92378@nixpkgs.nixlore.dev>
References: <92378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92378#issuecomment-1109341988
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After that, PR significantly increased the size of the iso image. The image now contains the samba package, which is not needed there.
сс @jnetod @SuperSandro2000 @Mic92
