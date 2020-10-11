From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proto-plus: enable tests, disable for py2
Date: Sun, 11 Oct 2020 20:41:13 +0000
Message-ID: <100223.r506214688@nixpkgs.nixlore.dev>
In-Reply-To: <100223@nixpkgs.nixlore.dev>
References: <100223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100223#pullrequestreview-506214688
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! I confirmed locally that it builds, and that `proto` can be imported even without `google_api_core` as a propagated build import.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
