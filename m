From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling v4l-utils for aarch64 fails
Date: Thu, 31 Mar 2022 12:40:58 +0000
Message-ID: <166416.c1084528016@nixpkgs.nixlore.dev>
In-Reply-To: <166416@nixpkgs.nixlore.dev>
References: <166416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166416#issuecomment-1084528016
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `v4l-utils.override{withGUI = false;}` works in my project.
