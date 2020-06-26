From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.2.0 -> 1.3.1
Date: Fri, 26 Jun 2020 07:31:00 +0000
Message-ID: <91515.r438072987@nixpkgs.nixlore.dev>
In-Reply-To: <91515@nixpkgs.nixlore.dev>
References: <91515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91515#pullrequestreview-438072987
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine here:

Result of `nixpkgs-review pr 91515` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- onnxruntime

The output and dev output seem to have the correct files.

Seems like darwin fails with a hash mismatch?
