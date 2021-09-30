From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs: 0.8.12 -> 0.9.0
Date: Thu, 30 Sep 2021 11:18:32 +0000
Message-ID: <140018.c931229706@nixpkgs.nixlore.dev>
In-Reply-To: <140018@nixpkgs.nixlore.dev>
References: <140018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140018#issuecomment-931229706
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the inclusion of the macOS security framework related to dynamic linking?

No, unrelated. The inclusion is because some new cargo dependency requires it.
