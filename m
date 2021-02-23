From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Tue, 23 Feb 2021 22:46:59 +0000
Message-ID: <114181.c784568045@nixpkgs.nixlore.dev>
In-Reply-To: <114181@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#issuecomment-784568045
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it looks like Home Assistant breaks with 0.7.0 (looks like an API change, I have previously been using 0.6.2 successfully).  I'll downgrade this since it seems better to commit something that works with Home Assistant rather than just go to latest.
