From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pam: 1.3.1 -> 1.5.1
Date: Sun, 20 Dec 2020 00:45:08 +0000
Message-ID: <107185.c748545738@nixpkgs.nixlore.dev>
In-Reply-To: <107185@nixpkgs.nixlore.dev>
References: <107185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107185#issuecomment-748545738
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlabeling `security` as 1.3.1 was not vulnerable. Per https://github.com/linux-pam/linux-pam/pull/300#issuecomment-731163822 the issue was introduced with release 1.5.0.

@GrahamcOfBorg eval
