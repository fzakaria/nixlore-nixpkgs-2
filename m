From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aws-sdk-cpp:_1.9.150_=E2=86=92_1.9.238?=
Date: Wed, 20 Apr 2022 08:10:42 +0000
Message-ID: <169281.rc853851076@nixpkgs.nixlore.dev>
In-Reply-To: <169281.rc852638855@nixpkgs.nixlore.dev>
References: <169281@nixpkgs.nixlore.dev> <169281.rc852638855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169281#discussion_r853851076
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/gcc11.patch b/pkgs/development/libraries/aws-sdk-cpp/gcc11.patch
> @@ -0,0 +1,164 @@
> +diff --git a/aws-cpp-sdk-cloudfront-integration-tests/CloudfrontOperationTest.cpp b/aws-cpp-sdk-cloudfront-integration-tests/CloudfrontOperationTest.cpp

Apparently AWS does in their infinite wisdom... but only in some files!
