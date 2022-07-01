From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourou: init at 0.7.2
Date: Fri, 01 Jul 2022 04:13:26 +0000
Message-ID: <179678.rc911600496@nixpkgs.nixlore.dev>
In-Reply-To: <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
References: <179678@nixpkgs.nixlore.dev> <179678.patch.b774a842d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179678#discussion_r911600496
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gourou/base64.patch b/pkgs/development/libraries/gourou/base64.patch
> @@ -0,0 +1,143 @@
> +diff --git a/include/base64.h b/include/base64.h
> +new file mode 100644
> +index 000000000000..cdfdc04d0bb1
> +--- /dev/null
> ++++ b/include/base64.h

This is not a patch, it is a file inclusion disguised as patch.

Why?
