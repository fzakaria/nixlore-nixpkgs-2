From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sun, 31 Jan 2021 05:10:44 +0000
Message-ID: <111299.c770327779@nixpkgs.nixlore.dev>
In-Reply-To: <111299@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#issuecomment-770327779
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also works on macOS
```
$ ./result/bin/nikto -host 192.168.0.1      
- Nikto v2.2.0
---------------------------------------------------------------------------
+ Target IP:          192.168.0.1
+ Target Hostname:    192.168.0.1
+ Target Port:        80
+ Start Time:         2021-01-31 12:10:16 (GMT7)
---------------------------------------------------------------------------
```
