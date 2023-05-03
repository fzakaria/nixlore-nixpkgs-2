From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard-jh package: Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Date: Wed, 03 May 2023 14:48:52 +0000
Message-ID: <229659.c1533167699@nixpkgs.nixlore.dev>
In-Reply-To: <229659@nixpkgs.nixlore.dev>
References: <229659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229659#issuecomment-1533167699
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the debug logs it seems like it should fail on Wayland as well - however it works fine on my Wayland machine. I will take a proper look later.
