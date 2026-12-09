Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812119;
	b=HjLfSz0Eu+bfw5L6a7tNs9H4gv1jnB1iTPEluMRYpzYS8rhatg+adFOUAdRVfGaJuyr7
	 oSUys2ZtXD22QZEytUdENGVOjRPC8NRaWNA15ZjgVQE4uIVh+mLVauv73Ik98y3K9BhOG
	 A5rmn42HwOt4XLJ4/cTp9a9WTITEft5iWte77JFw5zsdb4JgFYtXTTG/BgXwHY3IXbh5L
	 kPtk9UYVeKwHfFgsLudq6/YichVICf8S2B4YzGumk9RUev/5bO1H1kgGfLxbUXoxIAJkv
	 AxDXpHskWG1FnSp7sngn9dPAa1FI0BZvws3O8w/9JIrKDuLd9vn1AbmIeLS2AbCXXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812119;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=TodokVUQCxmz39xvmW7IsL6L0n9ilMoNXjOI9SK23kE=;
	b=u+dCVQKZEKmB4Dh2t2scRxU36by4bf9UoFqozyKhQ8h9+PgJW9vSCjX4/qfKFYBoKT/P
	 2/ARbpHRFxxYJVyYFGXY8k32Nt11Q79hE4b/SbwT68Fq1OlM6OADE5b4Av6aG6hVXSGNW
	 d33hlhc4+tRpaJnoj76fwOaRd1N2Sn9nDdLeKQZmqkvJN2Evlpudy8KeeBt3A1MyYs041
	 EU0oGKJpqCz/rM8iM5jylziOHMVUO42faewreZ80o11JDZ8gNABupVYFD0MxbHkmhVQG9
	 BhaJYBve8CDjq1/0Gar3r4zDxqKJ2UOBgdVw3MbI0g9l7E9u8miNy3dPyiKn9QNaQXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gUGP7a2k;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853A7606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gUGP7a2k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796812118;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TodokVUQCxmz39xvmW7IsL6L0n9ilMoNXjOI9SK23kE=;
	b=gUGP7a2kV05cDxgSLxDqI5FfJM0BNERdrf0a7qPjze1z3RUetbyQ+8AP9K1KiiBo5Ux7DA
	TyJeHc5Ivwf5u++kB6I+1gmSz8OzWDU26lDdDt9uVn8Q/Z6H17CRDzJowda04lhWO8Tp5M
	KmZckSeiOHU/KdpO9Zs74jB3JRV+C7E=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-539-YeTzG9sGMu-K_dEuJ2Qy9A-1; Wed,
 9 Dec 2026 10:28:25 +0000
X-MC-Unique: YeTzG9sGMu-K_dEuJ2Qy9A-1
X-Mimecast-MFC-AGG-ID: YeTzG9sGMu-K_dEuJ2Qy9A_1796812104
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 48D2C1993DD5
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 10:28:24 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1598B195605C;
	Wed,  9 Dec 2026 10:28:22 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: kvm@vger.kernel.org
Cc: vvishal@redhat.com
Subject: [PATCH kvm-unit-tests 2/7] python: add Target class for vmm
Date: Wed,  9 Dec 2026 11:28:12 +0100
Message-ID: <20261209102817.153728-3-pbonzini@redhat.com>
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

Add the skeleton of the class(es) that will contain the QEMU and kvmtool
invocation logic.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 python/kut/config.py        | 32 ++++++++++++++++++++++++++++++--
 python/kut/vmm.py           | 31 +++++++++++++++++++++++++++++++
 python/tests/test_config.py | 35 ++++++++++++++++++++++++++++++++++-
 python/tests/test_vmm.py    | 19 +++++++++++++++++++
 4 files changed, 114 insertions(+), 3 deletions(-)
 create mode 100644 python/kut/vmm.py
 create mode 100644 python/tests/test_vmm.py

diff --git a/python/kut/config.py b/python/kut/config.py
index 9c3397a1..97427b45 100644
--- a/python/kut/config.py
+++ b/python/kut/config.py
@@ -3,10 +3,37 @@
 from __future__ import annotations
 
 import os
+from dataclasses import dataclass
 from pathlib import Path
+from typing import overload
+
+from .vmm import Target, get_target
 
 
-def read_config(path: str | os.PathLike[str] = "config.mak") -> dict[str, str]:
+@dataclass(kw_only=True)
+class Config:
+    values: dict[str, str]
+    target: Target
+
+    @overload
+    def get(self, key: str, default: str | None = None) -> str | None:
+        ...
+
+    @overload
+    def get(self, key: str, default: str) -> str:
+        ...
+
+    def get(self, key: str, default: str | None = None) -> str | None:
+        return self.values.get(key, default)
+
+    def __getitem__(self, key: str) -> str:
+        return self.values[key]
+
+    def __contains__(self, key: str) -> bool:
+        return key in self.values
+
+
+def read_config(path: str | os.PathLike[str] = "config.mak") -> Config:
     """Read the KEY=value assignments written by configure."""
     path = Path(path)
     if not path.is_file():
@@ -28,4 +55,5 @@ def read_config(path: str | os.PathLike[str] = "config.mak") -> dict[str, str]:
             raise ValueError(f"{path}:{lineno}: invalid assignment")
         values[key] = value.strip()
 
-    return values
+    values.setdefault("TARGET", "qemu")
+    return Config(values=values, target=get_target(values["TARGET"]))
diff --git a/python/kut/vmm.py b/python/kut/vmm.py
new file mode 100644
index 00000000..8e7dd301
--- /dev/null
+++ b/python/kut/vmm.py
@@ -0,0 +1,31 @@
+"""VMM target configuration."""
+
+from __future__ import annotations
+
+from dataclasses import dataclass
+from typing import ClassVar, Literal
+
+TARGET = Literal["qemu", "kvmtool"]
+
+
+@dataclass
+class Target:
+    name: ClassVar[TARGET]
+
+
+@dataclass
+class QEMU(Target):
+    name: ClassVar[TARGET] = "qemu"
+
+
+@dataclass
+class KVMTool(Target):
+    name: ClassVar[TARGET] = "kvmtool"
+
+
+def get_target(name: str) -> Target:
+    if name == "qemu":
+        return QEMU()
+    if name == "kvmtool":
+        return KVMTool()
+    raise ValueError(f"Unsupported target: {name}")
diff --git a/python/tests/test_config.py b/python/tests/test_config.py
index e39cd3e1..ca7157ee 100644
--- a/python/tests/test_config.py
+++ b/python/tests/test_config.py
@@ -16,6 +16,12 @@ class BuildConfigTest(unittest.TestCase):
             path.write_text(text, encoding="utf-8")
             yield path
 
+    def test_missing_config(self) -> None:
+        with tempfile.TemporaryDirectory() as directory:
+            path = Path(directory) / "config.mak"
+            with self.assertRaises(FileNotFoundError):
+                read_config(path)
+
     def test_assignments(self) -> None:
         with self.config_file("""\
 # Generated configuration.
@@ -27,16 +33,43 @@ CFLAGS=-DVALUE=a=b -O2
 LITERAL=$HOME # text
 ARCH=arm64
 """) as path:
-            self.assertEqual(read_config(path), {
+            config = read_config(path)
+            self.assertEqual(config.values, {
                 "ARCH": "arm64", "ARCH_LIBDIR": "arm64", "TEST_DIR": "arm",
                 "EMPTY": "", "CFLAGS": "-DVALUE=a=b -O2", "LITERAL": "$HOME # text",
+                "TARGET": "qemu",
             })
+            self.assertEqual(config.target.name, "qemu")
+            self.assertEqual(config["ARCH"], "arm64")
+            self.assertIn("ARCH", config)
+            self.assertIn("TARGET", config)
+            self.assertEqual(config["TARGET"], "qemu")
+            with self.assertRaises(KeyError):
+                _ = config["missing"]
+
+    def test_kvmtool_target(self) -> None:
+        with self.config_file("TARGET=kvmtool\n") as path:
+            config = read_config(path)
+            self.assertEqual(config.target.name, "kvmtool")
+            self.assertEqual(config["TARGET"], "kvmtool")
+            self.assertIn("TARGET", config)
 
     def test_invalid_assignment(self) -> None:
         with (self.config_file("ARCH=x86_64\ninvalid line\n") as path,
               self.assertRaisesRegex(ValueError, r"config.mak:2: invalid assignment")):
             read_config(path)
 
+    def test_invalid_config(self) -> None:
+        cases = (
+            ("TARGET=invalid\n",
+             "Unsupported target: invalid"),
+        )
+        for contents, message in cases:
+            with (self.subTest(contents=contents),
+                  self.config_file(contents) as path,
+                  self.assertRaisesRegex(ValueError, message)):
+                read_config(path)
+
 
 if __name__ == "__main__":
     unittest.main()
diff --git a/python/tests/test_vmm.py b/python/tests/test_vmm.py
new file mode 100644
index 00000000..f6912eff
--- /dev/null
+++ b/python/tests/test_vmm.py
@@ -0,0 +1,19 @@
+import unittest
+
+from kut.vmm import get_target
+
+
+class TargetTest(unittest.TestCase):
+    def test_qemu(self) -> None:
+        self.assertEqual(get_target("qemu").name, "qemu")
+
+    def test_kvmtool(self) -> None:
+        self.assertEqual(get_target("kvmtool").name, "kvmtool")
+
+    def test_invalid_target(self) -> None:
+        with self.assertRaisesRegex(ValueError, "Unsupported target: invalid"):
+            get_target("invalid")
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1


