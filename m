From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtpms: 0.7.4 -> 0.8.0
Date: Fri, 26 Feb 2021 17:36:33 +0000
Message-ID: <114479.c786790019@nixpkgs.nixlore.dev>
In-Reply-To: <114479@nixpkgs.nixlore.dev>
References: <114479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114479#issuecomment-786790019
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huum, on second thoughts, tpm2 is not flagged as experimental anymore. Could be worth it to enable it by default.
Most people using libtpms will run it with swtpm for tpm2 support.

please close in favor of #114491
