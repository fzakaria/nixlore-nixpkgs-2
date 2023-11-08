From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: downgrade to 5.15
Date: Wed, 08 Nov 2023 07:52:01 +0000
Message-ID: <219434.c1801260024@nixpkgs.nixlore.dev>
In-Reply-To: <219434@nixpkgs.nixlore.dev>
References: <219434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219434#issuecomment-1801260024
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently did some upstream work. I didn't encountered a hang: https://github.com/lkl/linux/pull/534 but fixed some other filesystem unmount issue. Maybe worth to give it a retry.
