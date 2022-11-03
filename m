From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Thu, 03 Nov 2022 10:11:23 +0000
Message-ID: <199318.c1301881497@nixpkgs.nixlore.dev>
In-Reply-To: <199318@nixpkgs.nixlore.dev>
References: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318#issuecomment-1301881497
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bump causing the breakage was reverted in https://github.com/NixOS/nixpkgs/pull/199279.
