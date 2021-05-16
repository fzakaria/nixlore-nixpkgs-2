From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: 21.02.0 -> 21.05.0
Date: Sun, 16 May 2021 08:30:10 +0000
Message-ID: <117658.c841786233@nixpkgs.nixlore.dev>
In-Reply-To: <117658@nixpkgs.nixlore.dev>
References: <117658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117658#issuecomment-841786233
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to fix `scribusUnstable` for this to move ahead? This already fixes the broken state of the rather popular `gdal` and `postgis` libraries: even though that's on Darwin, perhaps that's a higher priority, assuming there's a "regular" scribus that still works?
