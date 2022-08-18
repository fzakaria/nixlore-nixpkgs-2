From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblasCompat: 0.3.20 -> 0.3.21
Date: Thu, 18 Aug 2022 19:01:53 +0000
Message-ID: <186681.c1219839368@nixpkgs.nixlore.dev>
In-Reply-To: <186681@nixpkgs.nixlore.dev>
References: <186681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186681#issuecomment-1219839368
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package could do with some good suggested testing targets. I can think of: `numpy`, `scipy`, `opencv`.. any more suggestions? (that don't require excessive building)

(was it scikit-image we had trouble with in the past?)
