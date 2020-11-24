From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Tue, 24 Nov 2020 00:28:30 +0000
Message-ID: <101964.c732505032@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-732505032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most of these changes should be backported, assuming they don't cause regressions (most of them just had python2 as a build dependency)
