From: "leonewt0n" <leonewt0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update Nvidia Driver to latest Version
Date: Thu, 02 Jun 2022 15:54:35 +0000
Message-ID: <175956.c1145026315@nixpkgs.nixlore.dev>
In-Reply-To: <175956@nixpkgs.nixlore.dev>
References: <175956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175956#issuecomment-1145026315
X-GitHub-Login: leonewt0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes audio problem with HDMI output not working unless switching refresh rate to 60hz and back. With new driver audio works at 120 Hz on boot. Also, some games have improved performance with proton.
