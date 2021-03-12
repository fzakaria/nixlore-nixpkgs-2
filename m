From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Fri, 12 Mar 2021 10:45:35 +0000
Message-ID: <111975.c797405280@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-797405280
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a wrapper but reached the limit of my java skill : @avdv  Do you know how to solve this error when running execlog ?

```
Error: Could not find or load main class com.google.devtools.build.execlog.ExecLogParser
Caused by: java.lang.ClassNotFoundException: com.google.devtools.build.execlog.ExecLogParser
```
