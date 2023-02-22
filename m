From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Wed, 22 Feb 2023 01:46:58 +0000
Message-ID: <217330.c1439321738@nixpkgs.nixlore.dev>
In-Reply-To: <217330@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#issuecomment-1439321738
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to support cuda < 10.1? Why not just mark caffe as broken for cuda versions that are too old?
