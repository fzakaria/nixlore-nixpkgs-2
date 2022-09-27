From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ballerina: 2201.1.0 -> 2201.2.0
Date: Tue, 27 Sep 2022 12:26:21 +0000
Message-ID: <192704.c1259432587@nixpkgs.nixlore.dev>
In-Reply-To: <192704@nixpkgs.nixlore.dev>
References: <192704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192704#issuecomment-1259432587
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version seems to have some issues when run on top of Java 17. Cherry-picked the update into #193170 and forced Java 11.
