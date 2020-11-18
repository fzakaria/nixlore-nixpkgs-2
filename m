From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 22:10:56 +0000
Message-ID: <104193.c729988662@nixpkgs.nixlore.dev>
In-Reply-To: <104193@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#issuecomment-729988662
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, @andir. I've tested this with real AWS machines and it works correctly, fixing the issue preventing our AMI from working with IMDSv2.
