From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware workstation / player font issue (square characters instead of text)
Date: Sat, 11 Jun 2022 13:28:50 +0000
Message-ID: <177270.c1152928414@nixpkgs.nixlore.dev>
In-Reply-To: <177270@nixpkgs.nixlore.dev>
References: <177270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177270#issuecomment-1152928414
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that deleting `lib/vmware/libconf/etc/fonts/fonts.conf` fixes the issue.
Thanks a lot !
