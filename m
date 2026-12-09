Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812112;
	b=qzHaGx4jNy96taA6VQr2vfx5fSxX39vhxYdrLckpQz69qprfMAjzkD4rXUHFoIH/UlAj
	 cTGhc8wqavmt7izQ9BMtdxG3OxaiuAHhAwMnY/ec6QqSEfwAK7Y6xT3J/yqw5r5kzVgUw
	 ZXjjTHtEz5URDtgv/5AVsFNqB7tFYLMSFdyRNmfSWDBwKjN1XPO+0wGhcT39F5Dxjy93R
	 ooR8h/zQ7WrK6C1ZN9Nu5OeeLuStFW99BMoYC7k4tm7vGB5lOygGncWXxAMH5W7D3lhji
	 WlxT6sEpsjolVoQGFxmhFx93iWl5cLUXx1TYH/oWWTnAve9fezGTsun/ex0KRnddSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812112;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KTn1EkaNzTY+AFZs/ZX5pmnsFVYDNEAF6aMkpkkLLpg=;
	b=MPs+6NI4LMJ5NS8uOG9LmCIb+Qf9y7iSg6v2FwXc6JEeVzN2Q5EVjhAAaEtLyrZ1yCFD
	 iG7afrAYIzepqEmA+h2xl/LL5mVa4l9GjpEiBHHbP3BsLPf+irvAFWTNU1bPmwX4MmS2N
	 jP9rzXNS+inAYGe+2DzKyLnjmTl2n+SBzVpBVzGjwncy1Gi2K5mnesZRFTD6Q8v7IOnjC
	 gHtuZ4a7FqxUfjsa82T+L90hvz2DjwyIn4OXGT5nloLenWMqUEXyr5TZvV1sZz6ZXrBw5
	 EOY01+VT0t0RI8tsRZOc661Xyi14OgLyZjTx44mFAoVhuLPiC++2t4doYkCl6PfPbMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cOGVh1Lh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A510A606A33C
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A510A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cOGVh1Lh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812111;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KTn1EkaNzTY+AFZs/ZX5pmnsFVYDNEAF6aMkpkkLLpg=;
	b=cOGVh1LhppjLDVNCQmBkEMNa/ZYuvv+aGcziCd9zecXSz7qJa+H8ZSazkK6ZwoN0mqxjHw
	TUkDf190z3ik1tJ3lOCzOvTixBUH+UpnD8Dl1Fx72N72/vD62qX/F1ivEPa5EONDudF2nX
	xstEsuyyzvNFP6OIAF6LYMmp6aSeZNI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-bed2MDfuMMeOg7uggeiVow-1; Wed,
 9 Dec 2026 10:28:28 +0000
X-MC-Unique: bed2MDfuMMeOg7uggeiVow-1
X-Mimecast-MFC-AGG-ID: bed2MDfuMMeOg7uggeiVow_1796812107
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C098518009D7
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:27 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8FCE3195605A;
	Wed,  9 Dec 2026 10:28:26 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 4/7] python: add unittests.cfg reader
Date: Wed,  9 Dec 2026 11:28:14 +0100
Message-ID: <20261209102817.153728-5-pbonzini@redhat.com>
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

Parse unittests.cfg using ConfigParser into an array of TestEntry
dataclasses.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 python/kut/harness/__init__.py      |   0
 python/kut/harness/config.py        |  70 ++++++++++++++++++
 python/kut/vmm.py                   |   9 ++-
 python/tests/test_harness_config.py | 106 ++++++++++++++++++++++++++++
 4 files changed, 183 insertions(+), 2 deletions(-)
 create mode 100644 python/kut/harness/__init__.py
 create mode 100644 python/kut/harness/config.py
 create mode 100644 python/tests/test_harness_config.py

diff --git a/python/kut/harness/__init__.py b/python/kut/harness/__init__.py
new file mode 100644
index 00000000..e69de29b
diff --git a/python/kut/harness/config.py b/python/kut/harness/config.py
new file mode 100644
index 00000000..c1b31db7
--- /dev/null
+++ b/python/kut/harness/config.py
@@ -0,0 +1,70 @@
+"""Read test definitions for the harness."""
+
+from __future__ import annotations
+
+import os
+import shlex
+from collections.abc import Iterator
+from configparser import ConfigParser
+from dataclasses import dataclass, field
+
+from ..config import SUBARCH, parse_subarch
+from ..vmm import Target
+
+
+@dataclass
+class TestEntry:
+    name: str
+    kernel: str
+    groups: list[str] = field(default_factory=list)
+    smp: str = "1"
+    test_args: list[str] = field(default_factory=list)
+    opts: list[str] = field(default_factory=list)
+    arch: list[SUBARCH] | None = None
+    machine: str | None = None
+    check: str | None = None
+    accel: str | None = None
+    timeout: str = "90s"
+    target: list[str] | None = None
+
+
+class TestConfig:
+    """Test entries from a unittests.cfg file for the given VMM target.
+
+    Option fields are split using shell quoting rules without expanding shell
+    expressions.
+    """
+    def __init__(self, path: str | os.PathLike[str], target: Target) -> None:
+        parser = ConfigParser(interpolation=None, empty_lines_in_values=False)
+        with open(path, encoding="utf-8") as config_file:
+            parser.read_file(config_file)
+
+        self.tests: list[TestEntry] = []
+        for name in parser.sections():
+            values = {key: value.replace("\n", " ") for key, value in parser.items(name)}
+            # If both QEMU parameter names are present, the last one wins.
+            params = ""
+            for key, value in values.items():
+                if key in target.params_names:
+                    params = value
+            opts = " ".join(part for part in (target.default_opts, params) if part)
+            if not values.get("file"):
+                raise ValueError(f"{path}: test {name!r} has no file")
+            kernel = os.path.join(os.path.dirname(os.fspath(path)), values["file"])
+            self.tests.append(TestEntry(
+                name=name,
+                kernel=kernel,
+                groups=values.get("groups", "").split(),
+                smp=values.get("smp", "1"),
+                test_args=shlex.split(values.get("test_args", "")),
+                opts=shlex.split(opts),
+                arch=[parse_subarch(None, arch) for arch in values.get("arch", "").split()] or None,
+                machine=values.get("machine") or None,
+                check=values.get("check") or None,
+                accel=values.get("accel") or None,
+                timeout=values.get("timeout") or "90s",
+                target=values.get("target", "").split() or None,
+            ))
+
+    def __iter__(self) -> Iterator[TestEntry]:
+        return iter(self.tests)
diff --git a/python/kut/vmm.py b/python/kut/vmm.py
index 8e7dd301..7539fbb2 100644
--- a/python/kut/vmm.py
+++ b/python/kut/vmm.py
@@ -2,15 +2,19 @@
 
 from __future__ import annotations
 
+import os
 from dataclasses import dataclass
 from typing import ClassVar, Literal
 
 TARGET = Literal["qemu", "kvmtool"]
+KVMTOOL_DEFAULT_OPTS = "--nodefaults --network mode=none --loglevel=warning"
 
 
 @dataclass
 class Target:
     name: ClassVar[TARGET]
+    params_names: set[str]
+    default_opts: str
 
 
 @dataclass
@@ -25,7 +29,8 @@ class KVMTool(Target):
 
 def get_target(name: str) -> Target:
     if name == "qemu":
-        return QEMU()
+        return QEMU({"extra_params", "qemu_params"}, "")
     if name == "kvmtool":
-        return KVMTool()
+        default_opts = os.environ.get("KVMTOOL_DEFAULT_OPTS") or KVMTOOL_DEFAULT_OPTS
+        return KVMTool({"kvmtool_params"}, default_opts)
     raise ValueError(f"Unsupported target: {name}")
diff --git a/python/tests/test_harness_config.py b/python/tests/test_harness_config.py
new file mode 100644
index 00000000..c461e90f
--- /dev/null
+++ b/python/tests/test_harness_config.py
@@ -0,0 +1,106 @@
+from __future__ import annotations
+
+import tempfile
+import unittest
+from pathlib import Path
+
+from kut.harness.config import TestConfig, TestEntry
+from kut.vmm import QEMU, KVMTool, Target
+
+
+def fake_kvmtool(default_opts: str = "") -> Target:
+    return KVMTool({"kvmtool_params"}, default_opts)
+
+
+def fake_qemu(default_opts: str = "") -> Target:
+    return QEMU({"qemu_params", "extra_params"}, default_opts)
+
+
+class ConfigTest(unittest.TestCase):
+    def read_entries(
+        self, contents: str, target: Target | None = None,
+    ) -> tuple[Path, list[TestEntry]]:
+        with tempfile.TemporaryDirectory() as directory:
+            path = Path(directory) / "unittests.cfg"
+            path.write_text(contents, encoding="utf-8")
+            return path, list(TestConfig(path, target if target is not None else fake_qemu()))
+
+    def test_iteration(self) -> None:
+        with tempfile.TemporaryDirectory() as directory:
+            path = Path(directory) / "unittests.cfg"
+            path.write_text("[first]\nfile = first.flat\n[second]\nfile = second.flat\n",
+                            encoding="utf-8")
+            config = TestConfig(path, fake_qemu())
+        expected = [TestEntry("first", str(path.parent / "first.flat")),
+                    TestEntry("second", str(path.parent / "second.flat"))]
+        self.assertEqual(list(config), expected)
+        self.assertEqual(list(config), expected)
+
+    def test_defaults(self) -> None:
+        path, entries = self.read_entries(
+            "[first]\nfile = first.flat\narch =\n")
+        self.assertEqual(entries, [
+            TestEntry(name="first", kernel=str(path.parent / "first.flat"),
+                      groups=[], smp="1", test_args=[], opts=[], arch=None, machine=None,
+                      check=None, accel=None, timeout="90s", target=None),
+        ])
+
+    def test_missing_file(self) -> None:
+        for config in ("[test]\n", "[test]\nfile =\n"):
+            with (self.subTest(config=config),
+                  self.assertRaisesRegex(ValueError, "test.*has no file")):
+                self.read_entries(config)
+
+    def test_invalid_architecture(self) -> None:
+        with self.assertRaisesRegex(ValueError, "Unsupported architecture: invalid"):
+            self.read_entries("[test]\nfile = test.flat\narch = x86_64 invalid\n")
+
+    def test_shared_test_config_architectures(self) -> None:
+        _, entries = self.read_entries("[test]\nfile = test.flat\narch = arm arm64\n")
+        self.assertEqual(entries[0].arch, ["arm", "arm64"])
+
+    def test_values_and_continuations(self) -> None:
+        path, entries = self.read_entries("""\
+[sample]
+file = test.flat
+smp = $MAX_SMP
+test_args = 'foo bar'
+groups = foo   nodefault
+arch = x86_64 i386
+machine = pc
+check = /path=value
+accel = kvm
+timeout = 10s
+target = qemu
+    kvmtool
+qemu_params = -cpu max
+    -device 'example,property=100% value'
+kvmtool_params = --ignored
+""")
+        self.assertEqual(entries, [TestEntry(
+            name="sample", kernel=str(path.parent / "test.flat"), smp="$MAX_SMP",
+            test_args=["foo bar"], groups=["foo", "nodefault"], arch=["x86_64", "i386"],
+            machine="pc",
+            check="/path=value", accel="kvm", timeout="10s",
+            target=["qemu", "kvmtool"],
+            opts=["-cpu", "max", "-device", "example,property=100% value"],
+        )])
+
+    def test_vmm_options_and_alias_order(self) -> None:
+        config = """\
+[test]
+file = test.flat
+qemu_params = -first
+extra_params = -last
+kvmtool_params = --other
+"""
+        _, entries = self.read_entries(config)
+        self.assertEqual(entries[0].opts, ["-last"])
+        _, entries = self.read_entries(config, target=fake_kvmtool("--default"))
+        self.assertEqual(entries[0].opts, ["--default", "--other"])
+        _, entries = self.read_entries("[test]\nfile = test.flat\n", target=fake_qemu())
+        self.assertEqual(entries[0].opts, [])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1


