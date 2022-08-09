From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: Add library support
Date: Tue, 09 Aug 2022 15:24:18 +0000
Message-ID: <185694.r1066929732@nixpkgs.nixlore.dev>
In-Reply-To: <185694@nixpkgs.nixlore.dev>
References: <185694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185694#pullrequestreview-1066929732
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Tested working on my end.

Maybe a passthru test for `withLibraries`? I picked up your example and stubbed out something in https://github.com/abathur/nixpkgs/commit/ed9dca9cb3684606f12c78d85be7a6384ace8fb0.

Reviewed-by: abathur <abathur@users.noreply.github.com>
