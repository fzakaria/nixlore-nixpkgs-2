From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Sun, 06 Feb 2022 13:00:31 +0000
Message-ID: <155405.c1030827909@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1030827909
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hqurve yes, you are right. I mistook the protocols. Now I removed the kdeconnect completely, but when trying to connect with MTP, the device doesn't appear anywhere (not under mtp:/, no errors shown either). I'm happy to provide any debug info but I've not seen any errors. The device works under W*ndows too.
