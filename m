From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: update
Date: Tue, 20 Sep 2022 11:07:11 +0000
Message-ID: <186976.c1252194831@nixpkgs.nixlore.dev>
In-Reply-To: <186976@nixpkgs.nixlore.dev>
References: <186976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186976#issuecomment-1252194831
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have LLDB debugging with rust working in CLion? I only get the error `LLDB library not found: /nix/store/3zwqzysn0sm698pmp2aswm5lm7h7sfgx-clion-2022.2.1/clion/bin/lldb/linux/lib/liblldb.so`. 

Setting the LLDB path in the settings does not seem to have any effect (or all the values I tried to input are rejected). The console shows `Jetbrains UI DSL - Row is created with empty label`. If I navigate back to to the settings page after clicking OK the field is empty again.

![image](https://user-images.githubusercontent.com/1040871/191242286-26c8d39a-ef2e-42dd-abaa-c0215d7b6e05.png)
