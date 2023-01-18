From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.7.3 -> 15.7.5
Date: Wed, 18 Jan 2023 13:32:09 +0000
Message-ID: <211392.c1387080718@nixpkgs.nixlore.dev>
In-Reply-To: <211392@nixpkgs.nixlore.dev>
References: <211392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211392#issuecomment-1387080718
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, i just temporarily removed the `-I nixpkgs=../../../..` part from `update.py` , but #211323 should fix that issue.
