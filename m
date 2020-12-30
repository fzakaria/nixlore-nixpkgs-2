From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Wed, 30 Dec 2020 19:20:38 +0000
Message-ID: <107916.c752730364@nixpkgs.nixlore.dev>
In-Reply-To: <107916@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#issuecomment-752730364
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avnik Once staging-next is merged into master,[ stripping will be re-enabled on Wine](https://github.com/NixOS/nixpkgs/pull/89793/files#diff-149b4fbe45eb0629b80dc3408e72ddd7e0f47a90d1acdd94b06c459599a52209), so there won't be an overhead with debug symbols anymore.
