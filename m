From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package fxlinuxprint does not build anymore
Date: Tue, 07 Feb 2023 12:50:56 +0000
Message-ID: <215117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215117
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build fxlinuxprint

### Build log
```
trying https://onlinesupport.fujixerox.com/driver_downloads/fxlinuxpdf112119031.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: onlinesupport.fujixerox.com
```

### Additional context
fujixerox.com website apparently ceased to exist. The driver file is nowhere to be found on the internet. If anyone has it cached, I would appreciate if you could at least send it to me so that we can continue to use our (not so old, but really expensive) printer.

### Notify maintainers
@delan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215117
