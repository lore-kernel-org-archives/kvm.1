Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461184;
	b=aTjuCIIBCXkoNvhrsAPzGYpazzqoeOmHxGvelOvQi2xmvsXGQHhdQDebhila6SlZQhX0
	 slWJBql6yrEn87K51rbKEpQ34idRL0tGa5Hs093OJrhzxKqDI/J4nu4TO5tsD0/XRAHog
	 EaCkoxlaoFN4n8z5XnjkGt6oi7WOh+0M8/qPzd+kCeUhMSoDh/m0uIIjmquS04/LX9dMm
	 3ZsXgcuyYH9MidStmtipaEYkUoIxd9CiOhiu4Q0wlxlSwcq7Uq6tf3enJ4JzQ+wE1Znrh
	 H5XBKBRe3rF6ti2Gx+ZLaA2HnjWDzR6a+nl031tCGDA/IKYDioYhcq5fCTFRzkvsbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b2m8LAVW/JR0PpRYBhQkaToc6CHuoHBWDBMYhTRj22Q=;
	b=NGuH15SsqyTnF2CKl7ByKzOGRk7GXQff2RftFbMiaqMv1HMdOU0cw9Ax9xHZvv30nacA
	 hpVVVHhG2j6rixsgeXlImt/KxEdFjrRh16fl68pEnY+1dW9vhDHeSu9Cndo4NyiqQU8iw
	 hBYvWCJ9+VpmG2ENmTCKCLrml2aW9GODxIuQT59AYGEhNj2gZurj3ahNDSXSAHp3Ltc6D
	 vU3AuJtVrKIKLgLPdQbGEaduxDnMwmbdBJn3EKZJjCNOvcEYvZtBjZjAfoH1i9iCLVbVW
	 LonPuGKOjMN9E+vd7QyaRs2O4L6elhC8Yfg1dpeGV8YNptyxqg+Rl0Vamjfq/GIAU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTwMcBBa;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2403D606A682
	for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 12:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2403D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uTwMcBBa
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so36704735e9.0
        for <kvm@vger.kernel.org>; Mon, 28 Dec 2026 04:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461182; x=1799065982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2m8LAVW/JR0PpRYBhQkaToc6CHuoHBWDBMYhTRj22Q=;
        b=uTwMcBBadMFVNtmiAdoa03ga+DkhKISrIFp+Ca/e2tH6B4+nW+KcsrTOb8/p7i0cwC
         KTdllE9Wz1iFoi+ZU0xtK/UiymVdIOuLDfE82ucJbGodDj+NXh4iupXBZmgoiG0buag8
         BQ7rbOSVMUUIO1MJ88+sPtR/4chLx9U5l7MuDNLENXXvWTSc8k4eRNqICqJj+8PnyLgD
         verNDcuund5aDsSb9xq/aTAVy2t3YfBPbrSwTDVxDZdMftGb5FhjFDRyC9Hvblzo0k+/
         FODcJYkNKhsKwL4eKADhTSxk2qWIIrPFYNRiVNpiM6n3SdJ5vcmO+662V2lHoNST8YDF
         qcBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461182; x=1799065982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2m8LAVW/JR0PpRYBhQkaToc6CHuoHBWDBMYhTRj22Q=;
        b=Z24Vx1PMOZN5qEruAuG6OX1bIj4GdIIDslwK5c+/YNKrwOIkcV3WLmcfjGiubRZTv1
         RxhPqU8CVqcYJJCM2fC1LYnBPFrVde/MNJmRIB8vECzabkq3brhPbk2sqwDdVjFO4HA0
         ReBfCe3T91QlV++KmhFJbtmLAnoCANoKWjUaKZT2WMhnLcc4/ZEerfYHCarnxNkTWt6C
         MElIvr55O2YGEIgadYpJF/DsHakZcK5qb1K0yKn1dUGQTC4LWolZ0RvNlNYK4ELksJe3
         V0mBN0vt5AomOMLfrfK+r/fjCfeBHbp2lSMzLybthVu/LaAo4KBpjYp8H8w4Anx44for
         gyNw==
X-Forwarded-Encrypted: i=1; AL+hErELLtFdqO+W4SueavhZ6R4UsuAdWSP/vv5P5MKXPQ1Dzu/vUU3UpqFy+dDvyS4FYMsq7jM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDIHI0v93Inqsov1O4/2I0e7tMWznoQmQwzWNExThGWi5Fxtbg
	pRIU/FZzITbiWbhfSTuBK/hGfBIYksP+teI0usOviIcT8NLDpPmRTOcq
X-Gm-Gg: AZFdTZe9tGZyTR1eekJg+pCceT5n6JLIsYprciNgRkUekxQDu+aV2YcZ3t9M7hKQagU
	22HdRKFf1KVJeVLmBruaFGiktdPn+VS2nRh4f9CmLXmMEWMG/DzZO7pMp0uT8Mz53Z0GaoKWKCf
	IQ0pcLmfMNqidOo0E4CvsYdageZmiDJSHr/6J4KcTofHMrN0yq8ZNoPl4uLSyHE8JTIznSrt3kU
	OIL0ojPnes/lTUOpWQzADHvcQKe1kOYUoSw9dm5g4IXNcXIqcxS2wck8AY4ByJJp7ONgC8WZz0h
	KsolXMsITq8bTsss642I0Twzz4G3dHQqfmeIYHl7hf039g8WbyGzTuP5sVZgHkgy/0BKqlIyuXv
	QavH7dvQT3NtvqW2h3lCZMyolrnxmnz6ANx4IlU06qwyyTGNM1klw+tEyN1EtcZYdwYJ/uldUaj
	KKUyUNcdUqWZfK/x/2aJx4ioS6R6FEriYqhII+u832OGi7sh4Xpdgu2ZHdDIRXRYSeINXNpf7W1
	FOQMQ1N0v1VLzLSbQjdh+F5Fru11eCXgglrRCorKvtchVnQadNF7IarFRq+omAslMf/uqfdNBGu
	4SZ9y5cOI3dArg2R5Dv1pSX5v4mUWj0LaOCfSNUpEKZnMp82fi27cME/1oRygsKZ15H31WStoJ1
	UFKGCSvW5Ze4Q034=
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id 5b1f17b1804b1-4bdcf8df3e5mr329134585e9.30.1798461182503;
        Mon, 28 Dec 2026 04:33:02 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:33:02 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Eric Auger <eric.auger@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Mohamed Mediouni <mohamed@unpredictable.fr>,
	Khushit Shah <khushit.shah@nutanix.com>,
	Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	qemu-devel@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v4 3/3] tests/functional: Add nVHE-only EL2 tests for aarch64 virt
Date: Mon, 28 Dec 2026 17:32:43 +0500
Message-ID: <20261228123243.560011-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Run the kvm-unit-tests smoke test with vhe=off, once with the default
accelerator and once with KVM, and check that the guest kernel
initialized its hypervisor in nVHE mode.  The KVM test is skipped when
the host kernel cannot limit EL2 to nVHE.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - Keep the existing nvhe/vhe tests unchanged, add vhe=off tests for
   the default accelerator and for KVM, with a dmesg check.

 tests/functional/aarch64/test_kvm.py | 30 ++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tests/functional/aarch64/test_kvm.py b/tests/functional/aarch64/test_kvm.py
index c977e8c6d2aa..079717b9f214 100755
--- a/tests/functional/aarch64/test_kvm.py
+++ b/tests/functional/aarch64/test_kvm.py
@@ -30,7 +30,7 @@ class Aarch64VirtKVMTests(LinuxKernelTest):
     # base of tests
     KUT_BASE = "/usr/share/kvm-unit-tests/"
 
-    def _launch_guest(self, kvm_mode="nvhe"):
+    def _launch_guest(self, kvm_mode="nvhe", vhe=None, accel=None):
 
         self.set_machine('virt')
         kernel_path = self.ASSET_KVM_TEST_KERNEL.fetch()
@@ -39,8 +39,13 @@ def _launch_guest(self, kvm_mode="nvhe"):
         kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +
                                f"console=ttyAMA0 kvm-arm.mode={kvm_mode}")
 
+        if accel:
+            self.vm.add_args("-accel", accel)
         self.vm.add_args("-cpu", "max")
-        self.vm.add_args("-machine", "virt,gic-version=3,virtualization=on",
+        machine = "virt,gic-version=3,virtualization=on"
+        if vhe:
+            machine += f",vhe={vhe}"
+        self.vm.add_args("-machine", machine,
                          '-kernel', kernel_path,
                          '-append', kernel_command_line)
         self.vm.add_args("-smp", "2", "-m", "320")
@@ -50,6 +55,8 @@ def _launch_guest(self, kvm_mode="nvhe"):
         except VMLaunchFailure as excp:
             if "does not support providing Virtualization" in excp.output:
                 self.skipTest("accelerator has no virtualization support")
+            elif "KVM_CAP_ARM_EL2_E2H0" in excp.output:
+                self.skipTest("host KVM cannot limit EL2 to nVHE")
             else:
                 self.log.info("unhandled launch failure: %s", excp.output)
                 raise excp
@@ -65,6 +72,13 @@ def _smoketest_kvm(self):
         ec_and_wait(self, f"{self.KUT_BASE}/selftest-vectors-kernel", self.OK_CMD)
         ec_and_wait(self, f"{self.KUT_BASE}/selftest-vectors-user", self.OK_CMD)
 
+    # The guest kernel must run its hypervisor in nVHE mode
+    def _check_nvhe_mode(self):
+        ec_and_wait(self, "dmesg | grep -Eq "
+                    "'Hyp (nVHE )?mode initialized successfully' && "
+                    "! dmesg | grep -q ' VHE mode initialized'",
+                    self.OK_CMD)
+
     def test_aarch64_nvhe_selftest(self):
         self._launch_guest("nvhe")
         self._smoketest_kvm()
@@ -73,5 +87,17 @@ def test_aarch64_vhe_selftest(self):
         self._launch_guest("vhe")
         self._smoketest_kvm()
 
+    def test_aarch64_nvhe_only_selftest(self):
+        self._launch_guest("nvhe", vhe="off")
+        self._check_nvhe_mode()
+        self._smoketest_kvm()
+
+    def test_aarch64_nvhe_only_kvm_selftest(self):
+        # Under KVM, vhe=off makes QEMU request KVM_ARM_VCPU_HAS_EL2_E2H0
+        self.require_accelerator("kvm")
+        self._launch_guest("nvhe", vhe="off", accel="kvm")
+        self._check_nvhe_mode()
+        self._smoketest_kvm()
+
 if __name__ == '__main__':
     LinuxKernelTest.main()
-- 
2.47.3

