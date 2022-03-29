From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoipupdate.conf derivation is rebuilt every system deployment even when unchanged
Date: Tue, 29 Mar 2022 02:08:16 +0000
Message-ID: <164886.c1081324880@nixpkgs.nixlore.dev>
In-Reply-To: <164886@nixpkgs.nixlore.dev>
References: <164886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164886#issuecomment-1081324880
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy pasting an example off GitHub code search probably wasn't the brightest idea. Thank you, I understand clearly now that it needs to be a string that's a path on the deployment host.
