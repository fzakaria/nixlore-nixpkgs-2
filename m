From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis, qgis-ltr version bumps
Date: Sat, 19 Nov 2022 08:02:45 +0000
Message-ID: <199535.c1320829530@nixpkgs.nixlore.dev>
In-Reply-To: <199535@nixpkgs.nixlore.dev>
References: <199535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199535#issuecomment-1320829530
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #201400 has been merged, fixing the build problems reported in #196432. This means that QGIS (both LTR and non-LTR) is now again buildable on nixpkgs `master`¹. :tada:

(And that we can go forward with testing this PR here, I guess. :rocket:)

¹tested on 08b68b96729af13ba86a956199cd8a25a9754a39
