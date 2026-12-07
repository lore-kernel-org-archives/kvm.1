Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666490;
	b=Y1VuPcHnzglRn1mShnweduS6MRCBGKx/ud7GmIoE91mXTsaOb7PwcbiRNVpr17AFn4y1
	 7HKl9I+qBSYYvVfIi0AXXUI9qjFdsxhq3iMlREVpTrm/igp3A8f8rAn5Be4gdR3UYSAkq
	 xSUlVSqCnkRWFCbilYbyXYKN2t+GQ1Tde94cjIKs5Bln3+kgZBaFDdTkD2G6VHv7cv6Ff
	 x5qzorsTiLhNfnIHsg/k/9IStTnMH8zFbUrRJ0iS9FczEFHqvzP+wP+gxVIf2Rzk93cLT
	 oLWM75LFaVFFJgl/yZ/czf7Ty+WIV6HLProRXU4mExJ1KKcIdXcsBQlzfgWnUyogBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666490;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gk+k1S+7HJmS0v+Px8D592zmcTXh8lXG8InzYLVOVwE=;
	b=orjoN7DeG4nnSslPLv2tvzmylW+pqU8zqTaSJvAr7uUJYJbTbLo2t3F/0yYaF+h3L3Qt
	 oav1j7eqFa2J4sEix219NHXSGl+KyAudB1E+6NX8CvElNHFsqiNabduFjmU87vThxKD0b
	 ZOnjEjEpVT2eEwaBgriXkWtFx48Ey6JbIMzTFkh0M/nUCHuLHsBdn82Yc0nkeEPZemkOd
	 xu0Z8VGjVGx4PJ710SdU1jPL9yhWp7PfiBOOK/22kYi3mnYta1cCfnl85FoZTRlGUIA+L
	 NyjkQ3uGw3cM+sJsZzOWg+qRipTueARxLJN1IWwKEQKPvL+gooHG6uRq66aM6FwyjpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QkbBdn2r;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40203606A68D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40203606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QkbBdn2r
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n4M4pnVTUp8wGjXRyECXChZ+MvFpXUPXKsW5FLyEct4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666488; v=1; x=1797271288;
 b=QkbBdn2r6inezlxcRUMP8Pf5AVpiLAlyr2FLFQ8cDzv6WHz8fWSNbkwrG/47j3cH1KPH8rjr
 Aedv0ahrfCXlel/HUYsGp9RrqkAVbl8W+YbfyzJzb2mG9nzNJakFZ/pFifgEC4N5uA8rx9KmVsG
 V/eYURRSq3w0gmHWNuQJttZY=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ebc2689831344090;
	Mon, 07 Dec 2026 18:01:28 +0000
X-Mizu-Trace-ID: ebc2689831344090
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 11/11] riscv: Add BRS SBI requirement tests
Date: Mon,  7 Dec 2026 19:00:17 +0100
Message-ID: <20261207180017.421875-12-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207180017.421875-1-andrew.jones@linux.dev>
References: <20261207180017.421875-1-andrew.jones@linux.dev>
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

From: Xiang W <wangxiang@iscas.ac.cn>

Add a riscv-brs unit test for the SBI rules in the RISC-V Boot and
Runtime Services specification:

  SBI_010  spec version must be v2.0 or later
  SBI_020  HSM must be implemented
  SBI_030  TIME is required unless Sstc is present
  SBI_040  IPI is required unless IMSIC is present
  SBI_050  RFENCE is required unless IMSIC is present
  SBI_060  PMU is required unless Sscsrind and Ssccfg are all present
  SBI_070  DBCN is required when ACPI SPCR Interface Type is 0x15

Parse the extra ISA names used as skip conditions, and add the RFNC
and PMU extension IDs needed to probe those extensions.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/asm/isa.h |   3 +
 lib/riscv/asm/sbi.h |   8 +-
 lib/riscv/isa.c     |  12 ++-
 riscv/Makefile      |   1 +
 riscv/riscv-brs.c   | 192 ++++++++++++++++++++++++++++++++++++++++++++
 riscv/unittests.cfg |   4 +
 6 files changed, 215 insertions(+), 5 deletions(-)
 create mode 100644 riscv/riscv-brs.c

diff --git a/lib/riscv/asm/isa.h b/lib/riscv/asm/isa.h
index fb3af67d3aea..6516c86937af 100644
--- a/lib/riscv/asm/isa.h
+++ b/lib/riscv/asm/isa.h
@@ -13,6 +13,9 @@
  * by name not tracked here with cpu_has_extension_name()
  */
 enum {
+	ISA_SSAIA,
+	ISA_SSCCFG,
+	ISA_SSCSRIND,
 	ISA_SSTC,
 	ISA_MAX,
 };
diff --git a/lib/riscv/asm/sbi.h b/lib/riscv/asm/sbi.h
index 289a6a248855..987ea1dec6ed 100644
--- a/lib/riscv/asm/sbi.h
+++ b/lib/riscv/asm/sbi.h
@@ -44,13 +44,15 @@
 enum sbi_ext_id {
 	SBI_EXT_BASE = 0x10,
 	SBI_EXT_TIME = 0x54494d45,
-	SBI_EXT_IPI = 0x735049,
-	SBI_EXT_HSM = 0x48534d,
+	SBI_EXT_IPI  = 0x735049,
+	SBI_EXT_RFNC = 0x52464E43,
+	SBI_EXT_HSM  = 0x48534d,
 	SBI_EXT_SRST = 0x53525354,
+	SBI_EXT_PMU  = 0x504D55,
 	SBI_EXT_DBCN = 0x4442434E,
 	SBI_EXT_SUSP = 0x53555350,
 	SBI_EXT_FWFT = 0x46574654,
-	SBI_EXT_SSE = 0x535345,
+	SBI_EXT_SSE  = 0x535345,
 	SBI_EXT_DBTR = 0x44425452,
 };
 
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index f620827c9e6b..da5c3c64b235 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -40,8 +40,16 @@ static void isa_bit(const char *name, int len, void *data)
 {
 	struct thread_info *info = (struct thread_info *)data;
 
-	if (isa_match("sstc", name, len))
-		set_bit(ISA_SSTC, info->isa);
+#define ISA_MATCH_AND_SET(ext) \
+	if (isa_match(#ext, name, len)) \
+		set_bit(ISA_##ext, info->isa)
+
+	ISA_MATCH_AND_SET(SSAIA);
+	ISA_MATCH_AND_SET(SSCCFG);
+	ISA_MATCH_AND_SET(SSCSRIND);
+	ISA_MATCH_AND_SET(SSTC);
+
+#undef ISA_MATCH_AND_SET
 }
 
 static void isa_parse(const char *isa_string, int len, struct isa_info *info)
diff --git a/riscv/Makefile b/riscv/Makefile
index f90992ab0b71..8b3bb99a2195 100644
--- a/riscv/Makefile
+++ b/riscv/Makefile
@@ -15,6 +15,7 @@ tests += $(TEST_DIR)/sbi.$(exe)
 tests += $(TEST_DIR)/selftest.$(exe)
 tests += $(TEST_DIR)/sieve.$(exe)
 tests += $(TEST_DIR)/isa-dbltrp.$(exe)
+tests += $(TEST_DIR)/riscv-brs.$(exe)
 
 all: $(tests)
 
diff --git a/riscv/riscv-brs.c b/riscv/riscv-brs.c
new file mode 100644
index 000000000000..8dd469d9d55b
--- /dev/null
+++ b/riscv/riscv-brs.c
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * RISC-V BRS SBI requirement tests
+ *
+ * Copyright (C) 2026, Institute of Software, CAS., Xiang W <wangxiang@iscas.ac.cn>
+ */
+
+#include <libcflat.h>
+#include <devicetree.h>
+#include <asm/sbi.h>
+#include <asm/isa.h>
+#include <asm/smp.h>
+#include <acpi.h>
+
+static void check_sbi_010(void)
+{
+	struct sbiret ret;
+	unsigned long major, minor;
+
+	report_prefix_push("SBI_010");
+
+	ret = sbi_get_spec_version();
+	if (ret.error) {
+		report_fail("sbi_get_spec_version failed with %ld", ret.error);
+	} else {
+		major = ret.value >> SBI_SPEC_VERSION_MAJOR_SHIFT;
+		major = major & SBI_SPEC_VERSION_MAJOR_MASK;
+		minor = ret.value & SBI_SPEC_VERSION_MINOR_MASK;
+
+		report(sbi_mk_version(major, minor) >= sbi_mk_version(2, 0),
+			"SBI spec version is v2.0 or later (current %lu.%lu)", major, minor);
+	}
+
+	report_prefix_pop();
+}
+
+static void check_sbi_020(void)
+{
+	report_prefix_push("SBI_020");
+	report(sbi_probe(SBI_EXT_HSM), "HSM extension is implemented");
+	report_prefix_pop();
+}
+
+static void check_sbi_030(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_030");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSTC)) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("Sstc is present, TIME is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_TIME), "TIME extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_040(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_040");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSAIA)) {
+			has = false;
+			break;
+		}
+		if (cpus[cpu].imsic_pa == INVALID_PHYS_ADDR) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("IMSIC is present, IPI is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_IPI), "IPI extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_050(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_050");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSAIA)) {
+			has = false;
+			break;
+		}
+		if (cpus[cpu].imsic_pa == INVALID_PHYS_ADDR) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has)
+		report_skip("IMSIC is present, RFENCE is not mandated");
+	else
+		report(sbi_probe(SBI_EXT_RFNC), "RFENCE extension is implemented");
+
+	report_prefix_pop();
+}
+
+static void check_sbi_060(void)
+{
+	int cpu;
+	bool has = true;
+
+	report_prefix_push("SBI_060");
+
+	for_each_present_cpu(cpu) {
+		if (!cpu_has_extension(cpu, ISA_SSCSRIND)) {
+			has = false;
+			break;
+		}
+		if (!cpu_has_extension(cpu, ISA_SSCCFG)) {
+			has = false;
+			break;
+		}
+	}
+
+	if (has) {
+		/*
+		 * TODO: OE_SBI_060_010 also requires Smcsrind and Smcdeleg,
+		 * but they are M-mode extensions and not present in the S-mode
+		 * ISA string (DT or RHCT). Revisit if BRS clarifies how to detect them.
+		 */
+		report_skip("Sscsrind and Ssccfg are present, PMU is not mandated");
+	} else {
+		report(sbi_probe(SBI_EXT_PMU), "PMU extension is implemented");
+	}
+
+	report_prefix_pop();
+}
+
+static void check_sbi_070(void)
+{
+	report_prefix_push("SBI_070");
+
+	if (acpi_available()) {
+#ifdef CONFIG_EFI
+		struct spcr_descriptor *spcr;
+
+		spcr = find_acpi_table_addr(SPCR_SIGNATURE);
+		if (spcr == NULL) {
+			report_skip("SPCR is not present, DBCN is not mandated");
+		} else {
+			if (spcr->interface_type == 0x15) {
+				report(sbi_probe(SBI_EXT_DBCN), "DBCN extension is implemented");
+			} else {
+				report_skip("SPCR interface type is %#x (not 0x15), DBCN is not mandated",
+					    spcr->interface_type);
+			}
+		}
+#else
+		report_skip("ACPI not available, DBCN is not mandated");
+#endif
+	} else {
+		report_skip("ACPI not available, DBCN is not mandated");
+	}
+
+	report_prefix_pop();
+}
+
+int main(int argc, char **argv)
+{
+	report_prefix_push("riscv-brs");
+
+	check_sbi_010();
+	check_sbi_020();
+	check_sbi_030();
+	check_sbi_040();
+	check_sbi_050();
+	check_sbi_060();
+	check_sbi_070();
+
+	return report_summary();
+}
diff --git a/riscv/unittests.cfg b/riscv/unittests.cfg
index 9e9f58d9c406..990f03db0385 100644
--- a/riscv/unittests.cfg
+++ b/riscv/unittests.cfg
@@ -22,3 +22,7 @@ groups = sbi
 [dbltrp]
 file = isa-dbltrp.flat
 groups = isa sbi
+
+[riscv-brs]
+file = riscv-brs.flat
+groups = riscv-brs nodefault
-- 
2.56.1

