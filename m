From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Mon, 04 Jan 2021 21:03:47 +0000
Message-ID: <108402.r561341698@nixpkgs.nixlore.dev>
In-Reply-To: <108402@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#pullrequestreview-561341698
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this package include `systemd` service units? **If** so you might consider using `systemd.packages`.
