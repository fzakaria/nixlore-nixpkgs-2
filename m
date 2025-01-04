From: "dmuiX" <dmuiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Sat, 04 Jan 2025 23:57:50 +0000
Message-ID: <246835.c2571443722@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2571443722
X-GitHub-Login: dmuiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see any changes in entering the decryption password your device now?

According to here: section Bonus: Login once

https://www.pavelkogan.com/2014/05/23/luks-full-disk-encryption/
If this line is disabled 
You need to enter the decryption password twice.
