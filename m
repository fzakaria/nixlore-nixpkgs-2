From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuptime: 5.1.0 -> 5.2.0
Date: Tue, 16 Aug 2022 08:31:51 +0000
Message-ID: <186906.r1073708295@nixpkgs.nixlore.dev>
In-Reply-To: <186906@nixpkgs.nixlore.dev>
References: <186906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186906#pullrequestreview-1073708295
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should work as-is
but they've changed some systemd unit naming in their packaging and i've updated the module accordingly in #186914 which includes this change
