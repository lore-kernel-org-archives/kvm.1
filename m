Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666481;
	b=Sk010KPPg7z9KBp3/BJyhOIp8GgS+8jAQBAAQ2n0BPk195ZVJD6dPqTT/E98kR6/4uKM
	 tcJPpp4XkkG8ON/mnCJhEEFqVN4/ybb3vtBYIwQjoHC0RSwXNN2QbjO8MiygN63fLZwmT
	 7b0cSOOZ53N1zXT75ZBW1VFLYs7zFRUkKhVc4lvHgep2HTzkYjUgJWXTU67RsjXxJA7r+
	 ZTty1QFO1aB1D6pJHV4ux+I9lt13V+kK7U7HL28WXoe1oQ60zCCIjqzqfJZsK99sStcmM
	 9CkDGBA35CDg1+4EH6Y81nF9G/h2ouYpB3kKCZ6jHNxim7gOBNrImd7Xdl2CzyEM+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666481;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2VAYeEnR96Gim6CKtiif1Jdy4xytQ1yNMVx2CqFjlqk=;
	b=3IwIDUfQutn5fzjfOlk3UyHHm9FLuv1OW3Ty4g7X2sEV36wpyI20R2UpO5HSWUyfzVhr
	 GpJPOwXuklCBpvLscPmdV+wsVddQZyN7+oWM2TltBv2HNNRQmz/SJMEwAocLaWjfun9my
	 ELg1CB4f3a5wxtl7gWqKmmHaZGG3yCZaQf3TLF7k5tilItj1ew3PyMM4Xmdm4MH6sb2WL
	 7NUB22pxvaDn88RcQ1al1ZXydEa4D8q47KJ8/m3d9B8L131JSONK3zLDdi8TyhuaotIZm
	 YUKzxCOu5bzS5l37q3yLbe2R0EJS5Z4oANGnBKm9vkgkiLxZNiQZ+SPC9IkbGhED8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QL4HJt+l;
	arc=none smtp.remote-ip=95.215.58.83
Received: from mta1.migadu.com (out-83.mta1.migadu.com [95.215.58.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB571606A33C
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB571606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QL4HJt+l
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nn7tEu23Qk1jI/XAv4VI16VzC2oPRWuG//kSUh4iXgg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666479; v=1; x=1797271279;
 b=QL4HJt+ldo3qQut2KUYeRDVsZaaz3S/7hk8pAzzi/IB+fejpzUcV6vU77C11flpK5lQj1Mds
 RawzYC/oiZe31x62nDnlFqroovYGZjHRfvRAbX9BSVmFIa91xdSs8ayoDEzBazWoA0kmXjk9+bB
 QbLKzCvfqYYg6gRAEnsZZ3HE=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 000890f5f20b737e;
	Mon, 07 Dec 2026 18:01:19 +0000
X-Mizu-Trace-ID: 000890f5f20b737e
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 05/11] riscv: Add ACPI support for timer frequency discovery
Date: Mon,  7 Dec 2026 19:00:11 +0100
Message-ID: <20261207180017.421875-6-andrew.jones@linux.dev>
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

When ACPI is available, read the system time base frequency from the
RHCT. Otherwise, use the DT /cpus timebase-frequency property.

RHCT Time Base Frequency is the ACPI equivalent of the DT property
and is the same for all harts.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/acpi.h        |  9 +++++++++
 lib/riscv/timer.c | 35 +++++++++++++++++++++++------------
 2 files changed, 32 insertions(+), 12 deletions(-)

diff --git a/lib/acpi.h b/lib/acpi.h
index 89ae1398cca5..4d3aa017c6f9 100644
--- a/lib/acpi.h
+++ b/lib/acpi.h
@@ -20,6 +20,7 @@
 #define MADT_SIGNATURE ACPI_SIGNATURE('A','P','I','C')
 #define SPCR_SIGNATURE ACPI_SIGNATURE('S','P','C','R')
 #define GTDT_SIGNATURE ACPI_SIGNATURE('G','T','D','T')
+#define RHCT_SIGNATURE ACPI_SIGNATURE('R','H','C','T')
 
 #define ACPI_SIGNATURE_8BYTE(c1, c2, c3, c4, c5, c6, c7, c8) \
 	(((uint64_t)(ACPI_SIGNATURE(c1, c2, c3, c4))) |	     \
@@ -325,6 +326,14 @@ struct acpi_table_gtdt {
 	u32 virtual_el2_timer_flags;
 };
 
+struct acpi_table_rhct {
+	ACPI_TABLE_HEADER_DEF
+	u32 flags;
+	u64 time_base_freq;
+	u32 node_count;
+	u32 node_offset;
+};
+
 /* Reset to default packing */
 #pragma pack()
 
diff --git a/lib/riscv/timer.c b/lib/riscv/timer.c
index 18063b7ed98b..2d08cc4c5d60 100644
--- a/lib/riscv/timer.c
+++ b/lib/riscv/timer.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2024, James Raphael Tiovalen <jamestiotio@gmail.com>
  */
 #include <libcflat.h>
+#include <acpi.h>
 #include <devicetree.h>
 #include <limits.h>
 #include <asm/csr.h>
@@ -15,22 +16,32 @@
 
 void timer_get_frequency(void)
 {
-	const struct fdt_property *prop;
-	u32 *data;
-	int cpus, len;
+	if (acpi_available()) {
+#ifdef CONFIG_EFI
+		struct acpi_table_rhct *rhct;
 
-	assert_msg(dt_available(), "ACPI not yet supported");
-
-	const void *fdt = dt_fdt();
+		rhct = find_acpi_table_addr(RHCT_SIGNATURE);
+		assert_msg(rhct, "Cannot find ACPI RHCT");
+		timebase_frequency = rhct->time_base_freq;
+#else
+		assert_msg(false, "ACPI not available");
+#endif
+	} else {
+		const struct fdt_property *prop;
+		const void *fdt;
+		u32 *data;
+		int cpus, len;
 
-	cpus = fdt_path_offset(fdt, "/cpus");
-	assert(cpus >= 0);
+		fdt = dt_fdt();
+		cpus = fdt_path_offset(fdt, "/cpus");
+		assert(cpus >= 0);
 
-	prop = fdt_get_property(fdt, cpus, "timebase-frequency", &len);
-	assert(prop != NULL && len == 4);
+		prop = fdt_get_property(fdt, cpus, "timebase-frequency", &len);
+		assert(prop != NULL && len == 4);
 
-	data = (u32 *)prop->data;
-	timebase_frequency = fdt32_to_cpu(*data);
+		data = (u32 *)prop->data;
+		timebase_frequency = fdt32_to_cpu(*data);
+	}
 }
 
 void timer_start(unsigned long duration_us)
-- 
2.56.1

