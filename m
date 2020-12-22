From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Tue, 22 Dec 2020 09:24:22 +0000
Message-ID: <107341.c749441793@nixpkgs.nixlore.dev>
In-Reply-To: <107341@nixpkgs.nixlore.dev>
References: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341#issuecomment-749441793
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted both master (9f52d1f2342) and release-20.09 (9d6d90666e7) for now.
