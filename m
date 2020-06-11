From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: increase the page size alignment on Aarch64 to support 64K pages
Date: Thu, 11 Jun 2020 15:53:41 +0000
Message-ID: <89317.c642763103@nixpkgs.nixlore.dev>
In-Reply-To: <89317@nixpkgs.nixlore.dev>
References: <89317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89317#issuecomment-642763103
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could patchelf also check for aarch64 and set the proper with-page-size value?
