From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.3.0 -> 1.3.1
Date: Fri, 14 Jul 2023 11:44:18 +0000
Message-ID: <240893.c1635743627@nixpkgs.nixlore.dev>
In-Reply-To: <240893@nixpkgs.nixlore.dev>
References: <240893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635743627
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main motivation for the backport was the (potential) security fix. Plus, I assumed they won't have any breaking changes, since this is a patch release. But this change does indeed sound kind of risky.
