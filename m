From: "AnzenKodo" <AnzenKodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot freezes at Starting WPA supplicant
Date: Sun, 01 Jan 2023 04:36:36 +0000
Message-ID: <208881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208881
X-GitHub-Login: AnzenKodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When booting my laptop, which is running NisOS 23.05pre437883 on kernal 6.1.1, it freezes when it gets to WPA supplicant saying:

```
[ OK ] Started WPA supplicant
```

I have to use older generation NixOS 23.05pre434398 on kernel 6.0.12 for it to work.

**Expected behavior**

Continue to booting after `[OK] Starting WPA Supplicant`

**Additional context**

Stoped Working after: NixOS 23.05pre435935 kernel 6.1.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208881
