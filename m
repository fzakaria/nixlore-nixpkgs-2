From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guest troubles in Virtualbox after updating host to 22.05
Date: Thu, 23 Jun 2022 19:30:42 +0000
Message-ID: <177911.c1164789409@nixpkgs.nixlore.dev>
In-Reply-To: <177911@nixpkgs.nixlore.dev>
References: <177911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177911#issuecomment-1164789409
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing what might be the same issue with a Windows 10 guest, where the guest will seem to have trouble drawing (e.g., when opening the start menu) and then spontaneously restart. This happens very reproducibly shortly after booting the guest. If I reboot the host into my most recent 21.05-based configuration, the VM is rock solid.
