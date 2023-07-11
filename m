From: "TarCV" <TarCV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad.openvpn-mullvad: 2.5.3 -> 2.6.0
Date: Tue, 11 Jul 2023 07:02:45 +0000
Message-ID: <242385.c1630262306@nixpkgs.nixlore.dev>
In-Reply-To: <242385@nixpkgs.nixlore.dev>
References: <242385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242385#issuecomment-1630262306
X-GitHub-Login: TarCV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. Also updated configureFlags to match the flags from mullvadvpn-app-binaries on Linux too.
I think this is all that was required for this update.

I see Borg haven't added cole-h as a reviewer and he is the maintainer of this package. So should I ping him?
