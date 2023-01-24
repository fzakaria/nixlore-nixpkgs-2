From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: prepend added flags
Date: Tue, 24 Jan 2023 08:00:36 +0000
Message-ID: <207294.c1401516890@nixpkgs.nixlore.dev>
In-Reply-To: <207294@nixpkgs.nixlore.dev>
References: <207294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207294#issuecomment-1401516890
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right. The addFlags was added in https://github.com/NixOS/nixpkgs/commit/801078806b8664c8c5aa90587dcabf8b285e9269, with `meson` being the target at that time.
