From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: rely on upstream for default governor
Date: Sun, 04 Jul 2021 02:18:56 +0000
Message-ID: <129084.c873501679@nixpkgs.nixlore.dev>
In-Reply-To: <129084@nixpkgs.nixlore.dev>
References: <129084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129084#issuecomment-873501679
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, fthe generated configuration points to USERSPACE by default instead of SCHEDUTIL so rip.
