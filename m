From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android MTP issue in KDE: org.kde.kmtpd5: No such file or directory
Date: Tue, 11 Jan 2022 05:35:18 +0000
Message-ID: <151397.c1009615189@nixpkgs.nixlore.dev>
In-Reply-To: <151397@nixpkgs.nixlore.dev>
References: <151397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151397#issuecomment-1009615189
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my $0.02 - KDE MTP support on NixOS has always been extremely flaky for me. Sometimes it works great, sometimes transfers terminate and yet again, sometimes MTP is is just completely broken (unable to connect to device). I understand that there are some changes in plasma 5.25 for this, but that's only happening mid 2022.
