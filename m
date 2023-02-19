From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cimg: 3.2.0 -> 3.2.1"
Date: Sun, 19 Feb 2023 15:18:58 +0000
Message-ID: <217118.c1436015718@nixpkgs.nixlore.dev>
In-Reply-To: <217118@nixpkgs.nixlore.dev>
References: <217118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217118#issuecomment-1436015718
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found the issue again for gmic-qt being broken (finally back on laptop): #212563

Reverting this upgrade will not fix gmic-qt
