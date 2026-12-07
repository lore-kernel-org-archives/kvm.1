Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666489;
	b=AY3VolqhG/KIT9x+bkomBYs9t94JOEpqldvNgPqYEFvcGoniO3JvTx//Up128tz8c+Xj
	 Y5men+X74UyazQqeeYSybks15jBfqjdp4Ig5ng/n9R82rSTxwNgm3hE65O3DkS/fxRegK
	 LlAlCR/N8yTZpslPAt88+Rjqsg7noo/6W8OrD3alZ5urdqqAckqqaZ443w0Xbbd31/dYO
	 VHkKzrdCnbmtvRPxUCxDql6qXYQ50M6QZTRWk1GF2kntKIqhJj9m6lN4wP4KWuMoIoUxz
	 KPfOXxVxAIAB0MsXRKcOM1XMvgN90IOo/zy4iCvy/gPdp0c6zDSCRXstuDk5Do0uYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666489;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVOuSI5nov8g7V6Ynt9wyu/tn/vOKyiyaGONSSoN5u8=;
	b=l1VJdS7TFl0mT9+lJMjr+ncbYFrmS0y9USG0jlkZ3AzTalpCATaGLRzotsuxp2znPSBy
	 GWa3BKnx/LTX8aWHD+9duAZSaTUwO37RVcNZPa+AxHrq2iBC0eJYjpTfeMuT0k4ZWOucs
	 PdpJs42+n6o/ZnboYA/eABTc1hKQckTBUqJwzcxZDMR2DKxlLtDrqhkuj+voTbk8xtigN
	 KTxV3T+K6yUx4vuh+CWteQrnYA75+bsEhtCESvnDLtaBUB4rhN7Kk5VSkZrD2RXXrelfl
	 /YNbB6sxvQtb+LpfM0k71Zx3WtdsY8vTaCqhu55RpScB6VWcFCdnPXG3GJ5/ZtBCEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P3dex7uE;
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65951606A691
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65951606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P3dex7uE
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rvH86K7u/G6zViaBSWRmGq/56oZ2QFng1Dm7BHYEeTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666486; v=1; x=1797271286;
 b=P3dex7uEjO3xmgAjKM0j/eHT39ejcQlS/aeYwUwnGBnZ+vv1er+kWEAn9t9WVR7PxDPbCn80
 EmjoYYYnuahOpp3f7p5tmWKeQdRDg3FSL6J1gEChL0gh4/RcHbTYDzEGBNwPBommEoG8e6uzE91
 aTc16a+drXJHH4H0dM9sN6fc=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b499ab9ea6ff7c00;
	Mon, 07 Dec 2026 18:01:26 +0000
X-Mizu-Trace-ID: b499ab9ea6ff7c00
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 10/11] riscv: Capture IMSIC addresses at boot time
Date: Mon,  7 Dec 2026 19:00:16 +0100
Message-ID: <20261207180017.421875-11-andrew.jones@linux.dev>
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

Tests may want to use the IMSICs for MSIs and the upcoming BRS tests
want to confirm IMSICs are present. Provide those tests the S-mode
interrupt file addresses at boot time. Parse DT IMSIC nodes from
cpu_set_fdt() via imsic_init(). On ACPI, copy imsic_addr from the
MADT RINTC entry only when an IMSIC structure is present; ACPI
requires OSPM to ignore RINTC.imsic_addr otherwise.

Co-authored-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/asm/imsic.h     |  8 ++++
 lib/riscv/asm/processor.h |  1 +
 lib/riscv/imsic.c         | 87 +++++++++++++++++++++++++++++++++++++++
 lib/riscv/setup.c         | 13 ++++++
 riscv/Makefile            |  1 +
 5 files changed, 110 insertions(+)
 create mode 100644 lib/riscv/asm/imsic.h
 create mode 100644 lib/riscv/imsic.c

diff --git a/lib/riscv/asm/imsic.h b/lib/riscv/asm/imsic.h
new file mode 100644
index 000000000000..c011b106da8c
--- /dev/null
+++ b/lib/riscv/asm/imsic.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _ASMRISCV_IMSIC_H_
+#define _ASMRISCV_IMSIC_H_
+#include <asm/processor.h>
+
+void imsic_init(struct thread_info *ti);
+
+#endif /* _ASMRISCV_IMSIC_H_ */
diff --git a/lib/riscv/asm/processor.h b/lib/riscv/asm/processor.h
index 5a1df3557964..fa0c73567dec 100644
--- a/lib/riscv/asm/processor.h
+++ b/lib/riscv/asm/processor.h
@@ -16,6 +16,7 @@ struct thread_info {
 	unsigned long hartid;
 	unsigned long uid;
 	unsigned long isa[1];
+	phys_addr_t imsic_pa;		/* S-level interrupt file, INVALID_PHYS_ADDR if none */
 	unsigned long sp;
 	exception_fn exception_handlers[EXCEPTION_CAUSE_MAX];
 	exception_fn interrupt_handlers[INTERRUPT_CAUSE_MAX];
diff --git a/lib/riscv/imsic.c b/lib/riscv/imsic.c
new file mode 100644
index 000000000000..392d9b280e5e
--- /dev/null
+++ b/lib/riscv/imsic.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * IMSIC support
+ */
+#include <libcflat.h>
+#include <acpi.h>
+#include <bitops.h>
+#include <devicetree.h>
+#include <asm/imsic.h>
+#include <asm/processor.h>
+
+struct imsic_info {
+	unsigned long hartid;
+	phys_addr_t imsic_pa;
+};
+
+static void imsic_parse_fdt(int cpu_node, u64 hartid, void *data)
+{
+	struct imsic_info *info = (struct imsic_info *)data;
+	const void *fdt = dt_fdt();
+	int intc, node = -1;
+	u32 phandle;
+
+	if (info->hartid != hartid)
+		return;
+
+	info->imsic_pa = INVALID_PHYS_ADDR;
+
+	intc = fdt_subnode_offset(fdt, cpu_node, "interrupt-controller");
+	if (intc < 0)
+		return;
+
+	phandle = fdt_get_phandle(fdt, intc);
+
+	while ((node = fdt_node_offset_by_compatible(fdt, node, "riscv,imsics")) >= 0) {
+		struct dt_pbus_reg reg;
+		const fdt32_t *prop;
+		u64 stride, off;
+		u32 guest_bits;
+		int len, i;
+
+		prop = fdt_getprop(fdt, node, "interrupts-extended", &len);
+		if (!prop)
+			continue;
+
+		/* <phandle irq> pairs, since cpu-intc has #interrupt-cells = 1 */
+		for (i = 0; i + 1 < len / (int)sizeof(fdt32_t); i += 2) {
+			if (fdt32_to_cpu(prop[i]) == phandle &&
+			    fdt32_to_cpu(prop[i + 1]) == IRQ_S_EXT)
+				break;
+		}
+		if (i + 1 >= len / (int)sizeof(fdt32_t))
+			continue;
+
+		prop = fdt_getprop(fdt, node, "riscv,guest-index-bits", &len);
+		guest_bits = prop && len == sizeof(fdt32_t) ? fdt32_to_cpu(*prop) : 0;
+		stride = BIT_ULL(guest_bits) * SZ_4K;
+		off = (i / 2) * stride;
+
+		for (i = 0; dt_pbus_translate_node(node, i, &reg) == 0; i++) {
+			if (off < reg.size) {
+				assert(reg.size - off >= SZ_4K);
+				info->imsic_pa = reg.addr + off;
+				return;
+			}
+			off -= ALIGN(reg.size, stride);
+		}
+		assert_msg(false, "IMSIC interrupt file beyond reg regions");
+	}
+}
+
+void imsic_init(struct thread_info *ti)
+{
+	struct imsic_info info = {
+		.hartid = ti->hartid,
+	};
+	int ret;
+
+	if (acpi_available()) {
+		return;
+	} else {
+		ret = dt_for_each_cpu_node(imsic_parse_fdt, &info);
+		assert(ret == 0);
+	}
+
+	ti->imsic_pa = info.imsic_pa;
+}
diff --git a/lib/riscv/setup.c b/lib/riscv/setup.c
index 40e481ee3edb..1be7d4bf366a 100644
--- a/lib/riscv/setup.c
+++ b/lib/riscv/setup.c
@@ -17,6 +17,7 @@
 #include <on-cpus.h>
 #include <vmalloc.h>
 #include <asm/csr.h>
+#include <asm/imsic.h>
 #include <asm/isa.h>
 #include <asm/mmu.h>
 #include <asm/page.h>
@@ -51,6 +52,14 @@ uint64_t timebase_frequency;
 static struct mem_region riscv_mem_regions[NR_MEM_REGIONS + 1];
 
 #ifdef CONFIG_EFI
+static bool has_imsic = false;
+
+static int acpi_find_imsic(struct acpi_subtable_header *header)
+{
+	has_imsic = true;
+	return 0;
+}
+
 static int cpu_set_acpi(struct acpi_subtable_header *header)
 {
 	int cpu = nr_cpus++;
@@ -65,6 +74,8 @@ static int cpu_set_acpi(struct acpi_subtable_header *header)
 	if (!(intc->flags & ACPI_MADT_ENABLED))
 		return 0;
 
+	/* RINTC.imsic_addr is ignored unless an IMSIC MADT structure is present. */
+	cpus[cpu].imsic_pa = has_imsic ? intc->imsic_addr : INVALID_PHYS_ADDR;
 	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
@@ -82,6 +93,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 
 	cpus[cpu].cpu = cpu;
 	cpus[cpu].hartid = regval;
+	imsic_init(&cpus[cpu]);
 	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
@@ -91,6 +103,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 static void cpu_init_acpi(void)
 {
 #ifdef CONFIG_EFI
+	acpi_table_parse_madt(ACPI_MADT_TYPE_IMSIC, acpi_find_imsic);
 	acpi_table_parse_madt(ACPI_MADT_TYPE_RINTC, cpu_set_acpi);
 #else
 	assert_msg(false, "ACPI not available");
diff --git a/riscv/Makefile b/riscv/Makefile
index 348a30a77df9..f90992ab0b71 100644
--- a/riscv/Makefile
+++ b/riscv/Makefile
@@ -39,6 +39,7 @@ cflatobjs += lib/on-cpus.o
 cflatobjs += lib/vmalloc.o
 cflatobjs += lib/riscv/bitops.o
 cflatobjs += lib/riscv/delay.o
+cflatobjs += lib/riscv/imsic.o
 cflatobjs += lib/riscv/io.o
 cflatobjs += lib/riscv/isa.o
 cflatobjs += lib/riscv/mmu.o
-- 
2.56.1

