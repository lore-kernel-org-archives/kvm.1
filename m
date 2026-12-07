Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666477;
	b=Vh3kcVZ01YDSWrNFtfMjdGAQxA4CxCrw8IMH+LUsEZ8nbwqwL1fU98kcwNH9rWSnZoKx
	 Wg+N/AMZcSdUkwtYcPytIDvBjkmA2bUL1PTDjJDnjWiSUcwZHbx4Qe9b2bcmSZJt1CV1B
	 z9sHzZ/B3BTPRkM0bow2VYTQT0/pB65s+LmLlEDTCUKIrQETdjTFGXNNyAdPWPhLRIRYu
	 73JRaw9BMqdFueKqWBvucjZ2Zarja/PW8eL424IxMJY3pbK5REAnvr3D97yhhknHS57sY
	 XF0km6kpN/25BrA7DKicEFCbK1Yg0u1d6/M0QHtU0iTjXbtB6t9K6WBJivZH18lIm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666477;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPBISC0eE5gb666obK++1jUHviN2iGZgv784WXW/uqM=;
	b=TPStka33VuSBTiZnl5tjjtsFrcir6nHBm1J8f+l8f7ygIc02uL3M2X3VjKaNXRygZsD9
	 IW5IleCquCcpDuqn0tYKs6e0iN9ax9UPsmxLR2iX7kfxrAOZRyrwZ/pKyrRyB9v1B4QSH
	 bkAt063KQZEZJyBWqK9CbH7mHRQLK8n2Q/JKLuzBOr1CSQFoR0CLBogQ2pz/veczx+4cL
	 jvtNPO01EKkU/enQI/IVeUJQKMDMjX0Mp0IvrusWup6K8qtF1tYTn9iHhsPgbPdu16Sl4
	 2fhA6IxOOrGrtB0PsoTEq/5N6sQrYZeykvcLhGgPUuh4BkhQoI2ddh71itTRP5qScqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p6M9uxNw;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41B0606A339
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41B0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p6M9uxNw
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=maXMXik7879eq/pO4kCtvYgkFA7186HiC47Z/rxRs1c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666474; v=1; x=1797271274;
 b=p6M9uxNwAtQOPkLDoet9rftpFpsWbogznf/J13RqIK8UqhMY6s0uq+UyilPX7bjFg0n0Cvv2
 ohF5J/EBcZdqBL+iCjoY/TZZH14qxQaH63eYOkUAV81EVQl7hSuSozOghZdizAC6i3lHbX/v1rV
 y8t+pP5hxqLNVl+2EdRuZVLA=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 93cbfba3fc7ab4f6;
	Mon, 07 Dec 2026 18:01:14 +0000
X-Mizu-Trace-ID: 93cbfba3fc7ab4f6
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 02/11] riscv: Apply acpi_available
Date: Mon,  7 Dec 2026 19:00:08 +0100
Message-ID: <20261207180017.421875-3-andrew.jones@linux.dev>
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

Convert !dt_available() to acpi_available() where appropriate.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/io.c  |  9 +++++----
 lib/riscv/isa.c | 11 ++++++-----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/lib/riscv/io.c b/lib/riscv/io.c
index b11634046b8f..966ed85fff9b 100644
--- a/lib/riscv/io.c
+++ b/lib/riscv/io.c
@@ -6,6 +6,7 @@
  * Copyright (C) 2023, Ventana Micro Systems Inc., Andrew Jones <ajones@ventanamicro.com>
  */
 #include <libcflat.h>
+#include <acpi.h>
 #include <bitops.h>
 #include <config.h>
 #include <devicetree.h>
@@ -102,15 +103,15 @@ static void uart0_init_fdt(void)
 
 static void uart0_init_acpi(void)
 {
-	assert_msg(false, "ACPI not available");
+	assert_msg(false, "ACPI not supported");
 }
 
 void io_init(void)
 {
-	if (dt_available())
-		uart0_init_fdt();
-	else
+	if (acpi_available())
 		uart0_init_acpi();
+	else
+		uart0_init_fdt();
 
 	if (uart0_base != UART_EARLY_BASE) {
 		printf("WARNING: early print support may not work. "
diff --git a/lib/riscv/isa.c b/lib/riscv/isa.c
index bc1c9c72045c..d55e69b05878 100644
--- a/lib/riscv/isa.c
+++ b/lib/riscv/isa.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2023, Ventana Micro Systems Inc., Andrew Jones <ajones@ventanamicro.com>
  */
 #include <libcflat.h>
+#include <acpi.h>
 #include <bitops.h>
 #include <devicetree.h>
 #include <string.h>
@@ -85,7 +86,7 @@ static void isa_parse_fdt(int cpu_node, u64 hartid, void *data)
 
 static void isa_init_acpi(void)
 {
-	assert_msg(false, "ACPI not available");
+	assert_msg(false, "ACPI not supported");
 }
 
 void isa_init(struct thread_info *ti)
@@ -97,11 +98,11 @@ void isa_init(struct thread_info *ti)
 	};
 	int ret;
 
-	if (dt_available()) {
+	if (acpi_available()) {
+		isa_init_acpi();
+	} else {
 		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
 		assert(ret == 0);
-	} else {
-		isa_init_acpi();
 	}
 }
 
@@ -119,7 +120,7 @@ bool cpu_has_extension_name(int cpu, const char *ext)
 		ret = dt_for_each_cpu_node(isa_parse_fdt, &info);
 		assert(ret == 0);
 	} else {
-		assert_msg(false, "ACPI not available");
+		assert_msg(false, "ACPI not supported");
 	}
 
 	return check->found;
-- 
2.56.1

