From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: change 'sha256'-style attributes 'hash'-style attributes
Date: Sun, 23 Apr 2023 12:10:07 +0000
Message-ID: <227783.r1396898784@nixpkgs.nixlore.dev>
In-Reply-To: <227783@nixpkgs.nixlore.dev>
References: <227783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227783#pullrequestreview-1396898784
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Actually we haven't decided whether SRI hash and the hash attribute is the preferred way forward (https://github.com/NixOS/rfcs/pull/131), but `hash` looks nicer/DRYer than `sha256` anyway. ¯\_(ツ)_/¯

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
