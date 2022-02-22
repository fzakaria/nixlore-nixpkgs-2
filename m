From: "int-index" <int-index@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidpi: Use gray-scale antialiasing for fonts
Date: Tue, 22 Feb 2022 20:43:55 +0000
Message-ID: <157997.r890340336@nixpkgs.nixlore.dev>
In-Reply-To: <157997@nixpkgs.nixlore.dev>
References: <157997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157997#pullrequestreview-890340336
X-GitHub-Login: int-index
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Grayscale antialiasing is indeed better on screens with sufficient pixel density. I tested the proposed configuration on a 3840x2160 27” screen and the text is quite nice to look at.

Reviewed-by: int-index <int-index@users.noreply.github.com>
