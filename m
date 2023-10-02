From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron No GSettings schemas are installed on the system
Date: Mon, 02 Oct 2023 10:41:29 +0000
Message-ID: <258560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258560
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In element-desktop, clicking on a picture to open it externally, crashes the application:

```

(electron:190114): GLib-GIO-ERROR **: 12:40:06.281: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

#254423

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258560
