From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: mark as broken
Date: Tue, 26 Apr 2022 18:20:50 +0000
Message-ID: <169989.c1110112468@nixpkgs.nixlore.dev>
In-Reply-To: <169989@nixpkgs.nixlore.dev>
References: <169989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169989#issuecomment-1110112468
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mass Python rebuilds are a bit of an issue in that every so often they will update packages I maintain - directly, not just via dependency update - breaking them in the process and then merging the broken version back into trunk without any notification.
