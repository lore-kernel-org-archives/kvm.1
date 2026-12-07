Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666483;
	b=PH5dBS57KGYKRcydxDaCatJ0/M3c9nDeXXTLeuEqsN9P29xWxMxm+ytBXlk2gID9edr4
	 mNW2PWY2N4VOWot7XxwVS/qqSZ1DnQK3+qswUeDkvOSBaDoRq5efbWkwciVG8+NJfguXZ
	 r9mdOOONCdRWGrfH/wWHsrlZw5pmJcWScF2j/yOQ9Lqs1mW2Kv54VGcQKumYbj0PwQJ2F
	 2A2hZgyddmV3ZJrduGige0zBWDg/Wck2T1cIrUEgmcZelFtQ2RGewPQurDrvdwf6ircKq
	 rsUnfGeORZGLt20MApJSnm7mvseUR4a7tC9xsLpBaBYzQieB/tZzqjkm4i7gn8ceoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666483;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TrS5Mm8i3HjGLCh0zKP71VJS8xpjB94Ms9GvIYswEb8=;
	b=BUuuLoSBagPGQXC0zqjD+3SDYCL8mO2ADj6OsETsTkYJMiEP63qtsGBKVvq0Y3ihorVO
	 bcsS+u/wcMmfhCdh9QUivkB24a6NhxiX6IzA2w1+6CtXFgZQKFPOHjzZ8mE9imP/JRmpt
	 fhfhFD2GKAIUuWNxcj5iNjtbuJv9SqRt2zlEg3PfKXLoLIlSx11B7QEaEN5uGqfn6MpKh
	 NuF6Bi23Jic/EWXpzx/vl+x6F/T4L/6KLNVOIG7ppJJKw3gvRxeP9Ygo60jWz6C1vA9N/
	 S8lsfZhbKfR52zsGdGen8TT53rRONO6AZl0BAbLNKDaCu+r7NG6Q1sieAM8S7u4FoVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ImL/MHum";
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF98606A696
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF98606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ImL/MHum
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7jmAFAPJ8C0wsqhN1Nvhv+ewv7VYZWpWWLngwPwQNfQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666480; v=1; x=1797271280;
 b=ImL/MHumBzSQQk7EsIqK37R0cGOYhNBtEWAp36kLK6iLiuT6V9Xj87IyrRPt0/nmsIZFhtP+
 sLGyqCruwTou+F2BDBCbv2E8aPC7jctutBrsMpmz5Fdkjk/u+ZSAq881IblVJ5MKVxMtmAt7sUs
 TE66S+rhJsY7qGehQWx5Nc1c=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 808cd24cdb82107e;
	Mon, 07 Dec 2026 18:01:20 +0000
X-Mizu-Trace-ID: 808cd24cdb82107e
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 06/11] riscv: Add ACPI support for ISA string discovery
Date: Mon,  7 Dec 2026 19:00:12 +0100
Message-ID: <20261207180017.421875-7-andrew.jones@linux.dev>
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

When a DT is not provided, walk the RHCT Hart Info nodes and parse
the referenced ISA String node instead of aborting in isa_init()
and cpu_has_extension_name().

Match the current hart by ACPI UID (DT still matches by hartid)
and feed the ISA string into the existing isa_parse() helper so
extension detection is shared by both firmware descriptions.

Rename isa_info.hartid to isa_info.id so the same iterator state
can hold either identifier.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/acpi.h      |  28 +++++++++++++
 lib/riscv/isa.c | 109 ++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 116 insertions(+), 21 deletions(-)

diff --git a/lib/acpi.h b/lib/acpi.h
index 4d3aa017c6f9..79fa2c8868bf 100644
--- a/lib/acpi.h
+++ b/lib/acpi.h
@@ -334,6 +334,34 @@ struct acpi_table_rhct {
 	u32 node_offset;
 };
 
+#define ACPI_RHCT_NODE_HEADER_DEF \
+	u16 type;	\
+	u16 length;	\
+	u16 revision;	\
+
+struct acpi_rhct_node {
+	ACPI_RHCT_NODE_HEADER_DEF
+	char data[];
+};
+
+enum acpi_rhct_node_type {
+	ACPI_RHCT_NODE_TYPE_ISA_STRING = 0x0,
+	ACPI_RHCT_NODE_TYPE_HART_INFO = 0xFFFF
+};
+
+struct acpi_rhct_node_isa_string {
+	ACPI_RHCT_NODE_HEADER_DEF
+	u16 isa_length;
+	char isa[];
+};
+
+struct acpi_rhct_node_hart_info {
+	ACPI_RHCT_NODE_HEADER_DEF
+	u16 num_offsets;
+	u32 uid;
+	u32 nodes[];
+};
+
 /* Reset to default packing */
 #pragma pack()
 
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index d55e69b05878..f620827c9e6b 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -13,7 +13,7 @@
 typedef void (*isa_func_t)(const char *, int, void *);
 
 struct isa_info {
-	unsigned long hartid;
+	unsigned long id;
 	isa_func_t func;
 	void *data;
 };
@@ -75,7 +75,7 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 	const struct fdt_property *prop;
 	int len;
 
-	if (hartid != info->hartid)
+	if (hartid != info->id)
 		return;
 
 	prop = fdt_get_property(dt_fdt(), cpu_node, "riscv,isa", &len);
@@ -84,44 +84,111 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 	isa_parse(prop->data, len, info);
 }
 
-static void isa_init_acpi(void)
+#ifdef CONFIG_EFI
+static void isa_parse_acpi(struct acpi_table_rhct *rhct,
+			   struct acpi_rhct_node_hart_info *hart_info, void *data)
 {
-	assert_msg(false, "ACPI not supported");
+	struct isa_info *info = (struct isa_info *)data;
+	struct acpi_rhct_node_isa_string *isa_string;
+	struct acpi_rhct_node *node;
+	u32 offset;
+
+	assert(hart_info->length >= sizeof(*hart_info));
+	if (hart_info->uid != info->id)
+		return;
+
+	assert(sizeof(*hart_info) + hart_info->num_offsets * sizeof(hart_info->nodes[0]) <=
+	       hart_info->length);
+	for (int i = 0; i < hart_info->num_offsets; i++) {
+		offset = hart_info->nodes[i];
+		assert(offset >= rhct->node_offset && offset <= rhct->length - sizeof(*node));
+		node = (void *)rhct + offset;
+		assert(node->length >= sizeof(*node) && node->length <= rhct->length - offset);
+		if (node->type == ACPI_RHCT_NODE_TYPE_ISA_STRING) {
+			isa_string = (void *)node;
+			assert(node->length >= sizeof(*isa_string));
+			assert(isa_string->isa_length >= sizeof("rv64"));
+			assert(sizeof(*isa_string) + isa_string->isa_length <= node->length);
+			assert(isa_string->isa[isa_string->isa_length - 1] == '\0');
+			isa_parse(isa_string->isa, isa_string->isa_length, info);
+		}
+	}
+}
+
+static int acpi_rhct_for_each_hart(void (*func)(struct acpi_table_rhct *,
+						struct acpi_rhct_node_hart_info *,
+						void *), void *data)
+{
+	struct acpi_rhct_node_hart_info *hart_info;
+	struct acpi_table_rhct *rhct;
+	struct acpi_rhct_node *node;
+	u32 offset;
+
+	rhct = find_acpi_table_addr(RHCT_SIGNATURE);
+	if (!rhct || rhct->length < sizeof(*rhct))
+		return -1;
+
+	offset = rhct->node_offset;
+	if (offset < sizeof(*rhct) || offset > rhct->length)
+		return -1;
+
+	for (int i = 0; i < rhct->node_count; i++) {
+		if (offset > rhct->length - sizeof(*node))
+			return -1;
+
+		node = (void *)rhct + offset;
+		if (node->length < sizeof(*node) || node->length > rhct->length - offset)
+			return -1;
+
+		if (node->type == ACPI_RHCT_NODE_TYPE_HART_INFO) {
+			hart_info = (void *)node;
+			func(rhct, hart_info, data);
+		}
+
+		offset += node->length;
+	}
+
+	return 0;
+}
+#endif
+
+static void isa_parse_info(int cpu, struct isa_info *info)
+{
+	int ret;
+
+	if (acpi_available()) {
+#ifdef CONFIG_EFI
+		info->id = cpus[cpu].uid;
+		ret = acpi_rhct_for_each_hart(isa_parse_acpi, info);
+		assert_msg(ret == 0, "ACPI: Failed to parse RHCT");
+#else
+		assert_msg(false, "ACPI not available");
+#endif
+	} else {
+		info->id = cpus[cpu].hartid;
+		ret = dt_for_each_cpu_node(isa_parse_fdt, info);
+		assert_msg(ret == 0, "DeviceTree: Failed to parse \"riscv,isa\"");
+	}
 }
 
 void isa_init(struct thread_info *ti)
 {
 	struct isa_info info = {
-		.hartid = ti->hartid,
 		.func = isa_bit,
 		.data = ti,
 	};
-	int ret;
 
-	if (acpi_available()) {
-		isa_init_acpi();
-	} else {
-		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
-		assert(ret == 0);
-	}
+	isa_parse_info(ti->cpu, &info);
 }
 
 bool cpu_has_extension_name(int cpu, const char *ext)
 {
 	struct isa_info info = {
-		.hartid = cpus[cpu].hartid,
 		.func = isa_name,
 		.data = &(struct isa_check){ .ext = ext, },
 	};
 	struct isa_check *check = info.data;
-	int ret;
-
-	if (dt_available()) {
-		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
-		assert(ret == 0);
-	} else {
-		assert_msg(false, "ACPI not supported");
-	}
 
+	isa_parse_info(cpu, &info);
 	return check->found;
 }
-- 
2.56.1

