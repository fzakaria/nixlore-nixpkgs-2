From: "Gonzih" <Gonzih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd: mark as broken
Date: Mon, 10 May 2021 19:00:12 +0000
Message-ID: <122341.c837155192@nixpkgs.nixlore.dev>
In-Reply-To: <122341@nixpkgs.nixlore.dev>
References: <122341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122341#issuecomment-837155192
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont even think this is go specific packaging knowledge that is required, linkerd codebase is packaged and structured unlike most of other golang codebases out there. So fix for this would be going deep into linkerd operations details and trying to make them work with nixpkgs golang tooling.
