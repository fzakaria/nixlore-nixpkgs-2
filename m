From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B4 -> B5.0.1
Date: Sun, 02 Jan 2022 14:10:53 +0000
Message-ID: <152171.c1003722084@nixpkgs.nixlore.dev>
In-Reply-To: <152171@nixpkgs.nixlore.dev>
References: <152171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152171#issuecomment-1003722084
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the new version removes a feature, so it's not full backward compatible. If someone uses this feature in 21.11, it should continue working for the whole lifetime of 21.11.
