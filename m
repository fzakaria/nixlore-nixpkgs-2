From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: 94.0.4606.50 -> 97.0.4692.56
Date: Tue, 04 Jan 2022 10:03:02 +0000
Message-ID: <153247.c1004672475@nixpkgs.nixlore.dev>
In-Reply-To: <153247@nixpkgs.nixlore.dev>
References: <153247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153247#issuecomment-1004672475
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree about the switch to an arch package source being a concern. It was the only place I could find this version of the file without fetching the entire chromium source.

If anyone can point me to another source I'm more than happy to amend the PR.

All I know is Vivaldi was crashing constantly on any site with media present without this change.
