Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812117;
	b=sZa/VSrInbDRKVui0a62DjN0VS9vy8myRq9b3+hdpcRhI+mACEOGR619BpV/Jh3/l1Sl
	 u81SsfRXQI4VP5f4pd4JJRVcU6YjB5HGysmIfM/UJf7KiFT3OBpwSsrGdyb47lO5ZjXt9
	 63RAJiubdwytqOMsDzdL4xM7TtLYXeu5pS4H7zCqerZsxGuSZjx7UhiA/v9d/2yuT50Mv
	 a/S8ChyqrkLbKmrhgqmM89fZMnDalL7f9jOJrLPtNSKQbATRq2z45RvSjc5Or7GXagVpK
	 AU3+u2ZXFxlx9BI5eFa98/5SjZpCmCPgdv2xVohYbaAx64uBausJndopXW33aQ8IWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812117;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=O6MX/2TiL9Se/CLfpqSvGY03L1KfYOD3GL3RaLLv3tI=;
	b=g1dT/PHYKoKTo4po9Aao2uQXQCzEkULmEsr9trDOrx8hmFIQbA09rf/BnzTruqX8ZEPF
	 TqS7KnJG7j/WXHvhG0W6utFpP68VKIQiLFGzXL1ROg/pUju5xGohDjPA7g7O4fvGdqrXn
	 eGvSqSd0OBuwa+0kfomd5X0pO7Z1bF/7hHG+ZuMN5Qx+OBwRxC+Jt/Cwk6VZmeZwOx+DD
	 anDv8NCz/7a1o223uR9t8SCXIi+XCOToP/UF6mGVWFK5dJqx1vGtt1w7qORkZNGSorZKq
	 sfIVDuvKmliKCH+61clicdm1sOqbytRIuxPTFrikruTT8JGulryKkAh5s+9iSk4pW1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LTWBTQVw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0818606A32F
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0818606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LTWBTQVw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812117;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O6MX/2TiL9Se/CLfpqSvGY03L1KfYOD3GL3RaLLv3tI=;
	b=LTWBTQVwkA2FlDTCF+/mtFk7Ex+IaFMNNrrsnkwkmJXQgaLsmbtSuM74oaC5UjfWsMNEaS
	cfgm1npMyQIf+KzZP5Js8beNc4AKYxNfyJln/9U4ZsP3zyNrAhgG6q3Io2KkgPI2EEjzrr
	KRAeziLG5Wqy48Mb87eLEZb95cMV7xY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-204-5A4QTHVHMy-8zWkt8RSyLA-1; Wed,
 9 Dec 2026 10:28:33 +0000
X-MC-Unique: 5A4QTHVHMy-8zWkt8RSyLA-1
X-Mimecast-MFC-AGG-ID: 5A4QTHVHMy-8zWkt8RSyLA_1796812113
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0161C1902847
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:33 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C86FF195605A;
	Wed,  9 Dec 2026 10:28:31 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 7/7] python: initial Python port of x86/run
Date: Wed,  9 Dec 2026 11:28:17 +0100
Message-ID: <20261209102817.153728-8-pbonzini@redhat.com>
In-Reply-To: <20261209102817.153728-1-pbonzini@redhat.com>
References: <20261209102817.153728-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

From: Vaibhav Vishal <vvishal@redhat.com>

Convert x86/run's QEMU binary lookup and accelerator selection, plus
the base QEMU invocation for a non-EFI x86 test.

scripts/arch-run.bash's run_test's timeout/migration wrapper and the
harness layer are out of scope for this commit.

Some comments in the new code reference the exact bash
function/line they port (e.g. search_qemu_binary(),
set_qemu_accelerator() in scripts/arch-run.bash) purely for later
cross-reference against the original shell implementation, not
as a design requirement going forward.

Signed-off-by: Vaibhav Vishal <vvishal@redhat.com>
[Split across kut.vmm, kut.accel, kut.run; introduce arch modules. - Paolo]
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 pyproject.toml             |  1 +
 python/.gitignore          |  1 +
 python/kut/accel.py        | 67 ++++++++++++++++++++++++++++++++++++
 python/kut/run/__init__.py | 17 +++++++++
 python/kut/run/__main__.py | 48 ++++++++++++++++++++++++++
 python/kut/run/x86.py      | 60 ++++++++++++++++++++++++++++++++
 python/kut/vmm.py          | 70 ++++++++++++++++++++++++++++++++++++--
 python/tests/test_vmm.py   | 36 +++++++++++++++++++-
 8 files changed, 297 insertions(+), 3 deletions(-)
 create mode 100644 python/kut/accel.py
 create mode 100644 python/kut/run/__init__.py
 create mode 100644 python/kut/run/__main__.py
 create mode 100644 python/kut/run/x86.py

diff --git a/pyproject.toml b/pyproject.toml
index 92284f69..673ebdec 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -3,6 +3,7 @@ target-version = "py310"
 
 [tool.ruff.lint]
 extend-select = ["TC006", "I", "COM", "Q", "RET", "ANN401"]
+ignore = ["TRY004"]
 
 [tool.ty.rules]
 missing-type-argument = "error"
diff --git a/python/.gitignore b/python/.gitignore
index 0d20b648..7a60b85e 100644
--- a/python/.gitignore
+++ b/python/.gitignore
@@ -1 +1,2 @@
+__pycache__/
 *.pyc
diff --git a/python/kut/accel.py b/python/kut/accel.py
new file mode 100644
index 00000000..ead365f8
--- /dev/null
+++ b/python/kut/accel.py
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""QEMU binary lookup and accelerator selection.
+
+Port of kvm_available(), hvf_available(), and set_qemu_accelerator() from
+scripts/arch-run.bash.
+"""
+
+from __future__ import annotations
+
+import os
+import subprocess
+from dataclasses import dataclass
+
+
+class AcceleratorError(RuntimeError):
+    """The requested accelerator is not available on this host."""
+
+
+def kvm_available(host: str, arch_name: str, arch: str) -> bool:
+    if not os.path.exists("/dev/kvm"):
+        return False
+    if host == arch_name:
+        return True
+    if host == "aarch64" and arch == "arm":
+        return True
+    return host == "x86_64" and arch == "i386"
+
+
+def hvf_available(host: str, arch_name: str, arch: str) -> bool:
+    result = subprocess.run(
+        ["sysctl", "-n", "kern.hv_support"], capture_output=True, text=True, check=False,
+    )
+    if result.stdout.strip() != "1":
+        return False
+    if host == arch_name:
+        return True
+    return host == "x86_64" and arch == "i386"
+
+
+@dataclass
+class Accelerator:
+    name: str
+    props: str
+
+
+def select_accelerator(accel: str, host: str, arch_name: str, arch: str) -> Accelerator:
+    # ACCEL may come in as "kvm,dirty-ring-size=4096" - split into the name
+    # QEMU's -accel expects and the ",props" suffix to reattach later.
+    name, sep, rest = accel.partition(",")
+    props = f",{rest}" if sep else ""
+
+    if name == "kvm" and not kvm_available(host, arch_name, arch):
+        raise AcceleratorError("KVM is needed, but not available on this host")
+    if name == "hvf" and not hvf_available(host, arch_name, arch):
+        raise AcceleratorError("HVF is needed, but not available on this host")
+
+    if not name:
+        # No ACCEL requested: auto-pick, preferring a hardware accelerator
+        # over software emulation, same order as set_qemu_accelerator().
+        if kvm_available(host, arch_name, arch):
+            name = "kvm"
+        elif hvf_available(host, arch_name, arch):
+            name = "hvf"
+        else:
+            name = "tcg"
+
+    return Accelerator(name=name, props=props)
diff --git a/python/kut/run/__init__.py b/python/kut/run/__init__.py
new file mode 100644
index 00000000..5f2738cd
--- /dev/null
+++ b/python/kut/run/__init__.py
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""Python runners for the various architectures."""
+
+from __future__ import annotations
+
+from typing import TYPE_CHECKING, Protocol
+
+if TYPE_CHECKING:
+    from ..accel import Accelerator
+    from ..config import Config
+
+
+class ArchRun(Protocol):
+    """Interface of the kut.run.<ARCH_LIBDIR> modules."""
+
+    def build_command(self, config: Config, accelerator: Accelerator) -> list[str]: ...
+    #def fixup_return_code(rc: int) -> int: ...
diff --git a/python/kut/run/__main__.py b/python/kut/run/__main__.py
new file mode 100644
index 00000000..5bb3d09c
--- /dev/null
+++ b/python/kut/run/__main__.py
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""Entry point for the Python test runners.
+
+Scope: config.mak, QEMU binary lookup, accelerator selection, and arch
+module invocation. The run_test/timeout/migration wrapper in
+scripts/arch-run.bash is not implemented yet.
+"""
+
+from __future__ import annotations
+
+import importlib
+import os
+import subprocess
+import sys
+from typing import cast
+
+from ..accel import select_accelerator
+from ..config import read_config
+from . import ArchRun
+
+
+def main(argv: list[str]) -> int:
+    if not argv:
+        print("usage: python3 -m kut.run <test.flat> [qemu args...]", file=sys.stderr)
+        return 2
+
+    try:
+        config = read_config()
+        try:
+            arch_module = cast(
+                "ArchRun", importlib.import_module(f"kut.run.{config['ARCH_LIBDIR']}"),
+            )
+        except ModuleNotFoundError as exc:
+            raise RuntimeError(f"unsupported ARCH_LIBDIR: {config['ARCH_LIBDIR']}") from exc
+        accelerator = select_accelerator(
+            os.environ.get("ACCEL", ""), config["HOST"], config["ARCH_NAME"], config["ARCH"],
+        )
+        command = arch_module.build_command(config, accelerator)
+    except (OSError, RuntimeError, ValueError) as exc:
+        print(exc, file=sys.stderr)
+        return 2
+
+    command += argv
+    print(" ".join(command))
+    return subprocess.call(command)
+
+if __name__ == "__main__":
+    raise SystemExit(main(sys.argv[1:]))
diff --git a/python/kut/run/x86.py b/python/kut/run/x86.py
new file mode 100644
index 00000000..c668ab0c
--- /dev/null
+++ b/python/kut/run/x86.py
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""Python port of x86/run, covering QEMU invocation for a non-EFI x86 test."""
+
+from __future__ import annotations
+
+from typing import TYPE_CHECKING
+
+from ..accel import Accelerator
+from ..config import Config
+from ..vmm import QEMU
+
+
+def build_command(config: Config, accelerator: Accelerator) -> list[str]:
+    target = config.target
+    if not isinstance(target, QEMU):
+        raise RuntimeError("x86/run requires the QEMU target")
+    qemu = target.find_binary(config)
+
+    # Device names in `-device ?` output are quoted (e.g. "pc-testdev"), so
+    # match on the quoted form to avoid accidental substring hits.
+    devices = target.device_list()
+    if '"pc-testdev"' not in devices:
+        raise RuntimeError("pc-testdev device not found")
+    if '"isa-debug-exit"' not in devices:
+        raise RuntimeError("isa-debug-exit device not found")
+
+    testdev = ["-device", "pc-testdev", "-device", "isa-debug-exit,iobase=0xf4,iosize=0x4"]
+    if '"pci-testdev"' in devices:
+        # Older QEMU builds don't have pci-testdev; it's optional.
+        testdev += ["-device", "pci-testdev"]
+
+    command = [
+        *qemu,
+        "--no-reboot",
+        "-nodefaults",
+        # Re-injecting lost PIT ticks would mask (x2)AVIC behavior under
+        # test, so tell QEMU to just discard them instead.
+        "-global",
+        "kvm-pit.lost_tick_policy=discard",
+        *testdev,
+        "-display",
+        "none",
+        "-serial",
+        "stdio",
+        "-accel",
+        f"{accelerator.name}{accelerator.props}",
+    ]
+    if config.get("CONFIG_EFI") != "y":
+        # EFI tests are loaded from a disk image by x86/efi/run, not via
+        # -kernel, so this flag is skipped in that case.
+        command.append("-kernel")
+
+    return command
+
+
+if TYPE_CHECKING:
+    from . import ArchRun
+    from . import x86 as _self  # noqa: PLW0406
+
+    _: ArchRun = _self
diff --git a/python/kut/vmm.py b/python/kut/vmm.py
index 7539fbb2..dba862c5 100644
--- a/python/kut/vmm.py
+++ b/python/kut/vmm.py
@@ -3,24 +3,90 @@
 from __future__ import annotations
 
 import os
-from dataclasses import dataclass
-from typing import ClassVar, Literal
+import shlex
+import shutil
+import subprocess
+from dataclasses import dataclass, field
+from typing import TYPE_CHECKING, ClassVar, Literal
+
+if TYPE_CHECKING:
+    from .config import Config
 
 TARGET = Literal["qemu", "kvmtool"]
 KVMTOOL_DEFAULT_OPTS = "--nodefaults --network mode=none --loglevel=warning"
 
 
+class VMMNotFoundError(RuntimeError):
+    """No usable VMM binary was found."""
+
+
 @dataclass
 class Target:
     name: ClassVar[TARGET]
     params_names: set[str]
     default_opts: str
+    _binary: list[str] | None = field(default=None, init=False)
+
+    def _search_binary(self, config: Config) -> list[str]:
+        raise NotImplementedError
+
+    def find_binary(self, config: Config) -> list[str]:
+        """Look up the VMM binary and cache the result in `binary`."""
+        self._binary = self._search_binary(config)
+        return self._binary
+
+    @property
+    def binary(self) -> list[str]:
+        """The VMM command found by find_binary()."""
+        if self._binary is None:
+            raise RuntimeError("find_binary() has not been called")
+        return self._binary
 
 
 @dataclass
 class QEMU(Target):
     name: ClassVar[TARGET] = "qemu"
 
+    def device_list(self) -> str:
+        """Output of `qemu -device ?`, used to probe for optional devices."""
+        result = subprocess.run(
+            [*self.binary, "-device", "?"],
+            stdout=subprocess.PIPE,
+            stderr=subprocess.STDOUT,
+            text=True,
+            check=False,
+        )
+        return result.stdout
+
+    def _search_binary(self, config: Config) -> list[str]:
+        # QEMU=<path> overrides the default qemu-system-$ARCH / qemu-kvm search,
+        # same as in search_qemu_binary() in scripts/arch-run.bash.
+        env_qemu = os.environ.get("QEMU")
+        if env_qemu:
+            return shlex.split(env_qemu)
+
+        qemu_arch = config["ARCH_NAME"]
+        candidates = env_qemu.split() if env_qemu else [f"qemu-system-{qemu_arch}", "qemu-kvm"]
+        # /usr/libexec is where some distros install qemu-kvm; not always on PATH.
+        search_path = os.environ.get("PATH", "") + os.pathsep + "/usr/libexec"
+
+        for candidate in candidates:
+            path = shutil.which(candidate, path=search_path)
+            if path is None:
+                continue
+            # Confirm it's actually QEMU and not some unrelated binary that
+            # happens to share the name (same check the bash version makes).
+            result = subprocess.run(
+                [path, "--help"], capture_output=True, text=True, check=False,
+            )
+            if "QEMU" in result.stdout:
+                return [path]
+
+        raise VMMNotFoundError(
+            "A QEMU binary was not found.\n"
+            "You can set a custom location by using the QEMU=<path> environment variable.",
+        )
+
 
 @dataclass
 class KVMTool(Target):
diff --git a/python/tests/test_vmm.py b/python/tests/test_vmm.py
index f6912eff..1104578b 100644
--- a/python/tests/test_vmm.py
+++ b/python/tests/test_vmm.py
@@ -1,6 +1,8 @@
 import unittest
+from unittest import mock
 
-from kut.vmm import get_target
+from kut.config import Config
+from kut.vmm import VMMNotFoundError, get_target
 
 
 class TargetTest(unittest.TestCase):
@@ -15,5 +17,37 @@ class TargetTest(unittest.TestCase):
             get_target("invalid")
 
 
+class QemuFindBinaryTest(unittest.TestCase):
+    def setUp(self) -> None:
+        self.config = Config(values={"ARCH_NAME": "x86_64"}, target=get_target("qemu"))
+
+    def test_env_split(self) -> None:
+        target = get_target("qemu")
+        with mock.patch.dict("os.environ", {"QEMU": "'/opt/my qemu/bin'"}):
+            self.assertEqual(target.find_binary(self.config), ["/opt/my qemu/bin"])
+        self.assertEqual(target.binary, ["/opt/my qemu/bin"])
+
+        target = get_target("qemu")
+        with mock.patch.dict("os.environ", {"QEMU": "/usr/bin/env qemu-kvm"}):
+            self.assertEqual(target.find_binary(self.config), ["/usr/bin/env", "qemu-kvm"])
+        self.assertEqual(target.binary, ["/usr/bin/env", "qemu-kvm"])
+
+    def test_binary_before_find_binary(self) -> None:
+        with self.assertRaisesRegex(RuntimeError, "find_binary"):
+            _ = get_target("qemu").binary
+
+    def test_not_found(self) -> None:
+        target = get_target("qemu")
+        with (
+            mock.patch.dict("os.environ", {}, clear=True),
+            mock.patch("shutil.which", return_value=None),
+            self.assertRaises(VMMNotFoundError),
+        ):
+            target.find_binary(self.config)
+
+        with self.assertRaisesRegex(RuntimeError, "find_binary"):
+            _ = target.binary
+
+
 if __name__ == "__main__":
     unittest.main()
-- 
2.56.1

