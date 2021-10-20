From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate aws-crt-cpp
Date: Wed, 20 Oct 2021 07:58:26 +0000
Message-ID: <142306.c947421366@nixpkgs.nixlore.dev>
In-Reply-To: <142306@nixpkgs.nixlore.dev>
References: <142306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142306#issuecomment-947421366
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to address this here, but can you think of an installCheck for nix that will check for AWS support, without needing internet access?

perhaps use minio? to check generic s3?
