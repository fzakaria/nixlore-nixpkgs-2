From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ParaView: pvpython/pvbatch cannot import `paraview` module
Date: Tue, 07 Feb 2023 16:46:17 +0000
Message-ID: <215144.c1421087941@nixpkgs.nixlore.dev>
In-Reply-To: <215144@nixpkgs.nixlore.dev>
References: <215144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215144#issuecomment-1421087941
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that building ParaView with Python 3.9 fixes the issue.
