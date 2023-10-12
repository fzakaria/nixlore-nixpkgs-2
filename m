From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] qt6: 6.5.3 -> 6.6.0
Date: Thu, 12 Oct 2023 07:51:20 +0000
Message-ID: <260239.c1759110898@nixpkgs.nixlore.dev>
In-Reply-To: <260239@nixpkgs.nixlore.dev>
References: <260239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260239#issuecomment-1759110898
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux? In case of the latter, which hardware?

@peterhoeg Thinkpad X13s

Looks like failure last time was due to OOM, succeeded on a retry with lower max-jobs.
