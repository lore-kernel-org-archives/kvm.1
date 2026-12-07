Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666484;
	b=vBgnQjk4gEXKAz9SqCroV8uKiTlM72WmEL0vzu9yuF0GR0MYywViJ/JjsWe9yEihONu2
	 oiQqhHq+1k7kRIW/L/dWsO2eBZABpeKwc2BxSyYinFDA6R68AmzZslwEOn6gNT1BH9U5D
	 HMVD0vRCWX0c8xh8OmHd/AAHbifOTUtfmjuV51v7VEDu5i3c/Nz8XkBn14le7oE7ypzCD
	 I6xBc8/ozCZCsH4s7zctDRkrq1mhkBUbGw26Q+7Qd/ISgjYeibB/EBJbPg6TEwTQrPVdL
	 esetyk7AR7Q6rByWZTcch9XznMAKFKhlLpofGejVuBrZPA2rNExZ5FNPYoYZoRS7I0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666484;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yrWULyFC/YQqarWvIii+EBo6FIHZC05Iu8hwf8oC7OU=;
	b=d5ULQ9dEdHhvJYtbUafyewNnM4wQdbcVwzIo9rgZloCJni/HXMFVzqxp9vOVTM/TLtrN
	 ZSkDc/eLnyKbalzsdM2pGkZ79Z2knTrINVE0dsHO8UrRDNCsCY+Sh5iWY0RWiGF+CiJZL
	 v4mKNtSgAS5O5f6uCeIoLUqV+Ak6/+7wkGNvCEjCit2xsTAMgukd/a7uGdBqcDXrK99xG
	 EfDipDEOaqP6YyJRVjpiChwkM77yXQhpGefgPZDpz/GdbGM6Ic1BDVHaTgaMfDt0x3Bco
	 GQXuiugC5v6aMtvvvyKULTgMt1HRuKiYW4K3gO+83ppRdjiu4vbODxkTuWZ8aRJbcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="k+U9hjP/";
	arc=none smtp.remote-ip=91.218.175.238
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AD4606A339
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AD4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=k+U9hjP/
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fM+64mbosBNRdwC+5g+aFRepxhL/Vx8YMVAaVRH1yyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666482; v=1; x=1797271282;
 b=k+U9hjP/Kpn5Ya8z6lhhMNzfLbDMmEAOGhRAiIHdzp7qaNmQp8IfQKwDB560/mgjRuN6wyCc
 KeMvqAK4wKRmY6nsIruR7aA5Us+fMcKVbIyNe3Mq4R1ICjMEh68gUUQvQJy/7i41uv1cVHZTB0i
 o085SaMNu1xuoL9kaRnZJSc8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b303a1cb1f7df084;
	Mon, 07 Dec 2026 18:01:22 +0000
X-Mizu-Trace-ID: b303a1cb1f7df084
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 07/11] riscv: Fall back to SBI DBCN when no UART is available
Date: Mon,  7 Dec 2026 19:00:13 +0100
Message-ID: <20261207180017.421875-8-andrew.jones@linux.dev>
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

Console setup currently relies on UART initialization. On EFI/ACPI
systems without a supported MMIO UART, initialization fails even when
the SBI DBCN console is available.

Probe SBI_EXT_DBCN during console initialization. Use the UART when it
is successfully initialized; if no UART is available, fall back to
SBI_EXT_DBCN_CONSOLE_WRITE when DBCN is supported. Report when early
printing may not work because the initialized UART differs from the
early UART base, or because DBCN is used instead.

Rename uart_lock to console_lock, since it protects both console
backends.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/io.c | 51 ++++++++++++++++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/lib/riscv/io.c b/lib/riscv/io.c
index 966ed85fff9b..bed5b620caf3 100644
--- a/lib/riscv/io.c
+++ b/lib/riscv/io.c
@@ -29,7 +29,12 @@
 static volatile u8 *uart0_base = UART_EARLY_BASE;
 static u32 uart0_reg_width = 1;
 static u32 uart0_reg_shift;
-static struct spinlock uart_lock;
+static struct spinlock console_lock;
+#ifdef CONFIG_SBI_CONSOLE
+static bool use_dbcn = true;
+#else
+static bool use_dbcn;
+#endif
 
 static u32 uart0_read(u32 num)
 {
@@ -72,16 +77,15 @@ static void uart0_init_fdt(void)
 				break;
 		}
 
-#ifdef CONFIG_SBI_CONSOLE
-		uart0_base = NULL;
-		return;
-#else
 		if (ret) {
+			if (sbi_probe(SBI_EXT_DBCN)) {
+				use_dbcn = true;
+				return;
+			}
 			printf("%s: Compatible uart not found in the device tree, aborting...\n",
 			       __func__);
 			abort();
 		}
-#endif
 	} else {
 		const fdt32_t *val;
 		int len;
@@ -103,20 +107,28 @@ static void uart0_init_fdt(void)
 
 static void uart0_init_acpi(void)
 {
-	assert_msg(false, "ACPI not supported");
+	assert_msg(sbi_probe(SBI_EXT_DBCN), "ACPI UART not supported");
+	use_dbcn = true;
 }
 
 void io_init(void)
 {
+	if (use_dbcn) {
+		assert_msg(sbi_probe(SBI_EXT_DBCN), "SBI DBCN console not available");
+		return;
+	}
+
 	if (acpi_available())
 		uart0_init_acpi();
 	else
 		uart0_init_fdt();
 
-	if (uart0_base != UART_EARLY_BASE) {
-		printf("WARNING: early print support may not work. "
-		       "Found uart at %p, but early base is %p.\n",
-		       uart0_base, UART_EARLY_BASE);
+	if (use_dbcn) {
+		printf("WARNING: early console used UART at %p, switching to DBCN.\n",
+		       UART_EARLY_BASE);
+	} else if (uart0_base != UART_EARLY_BASE) {
+		printf("WARNING: early console used UART at %p, found UART at %p.\n",
+		       UART_EARLY_BASE, uart0_base);
 	}
 }
 
@@ -127,31 +139,30 @@ void sbi_puts(const char *s)
 	unsigned long hi = upper_32_bits(addr);
 	unsigned long lo = lower_32_bits(addr);
 
-	spin_lock(&uart_lock);
+	spin_lock(&console_lock);
 	sbi_ecall(SBI_EXT_DBCN, SBI_EXT_DBCN_CONSOLE_WRITE, strlen(s), lo, hi, 0, 0, 0);
-	spin_unlock(&uart_lock);
+	spin_unlock(&console_lock);
 }
 
 void uart0_puts(const char *s);
 void uart0_puts(const char *s)
 {
 	assert(uart0_base);
-	spin_lock(&uart_lock);
+	spin_lock(&console_lock);
 	while (*s) {
 		while (!(uart0_read(UART_LSR_OFFSET) & UART_LSR_THRE))
 			;
 		uart0_write(0, *s++);
 	}
-	spin_unlock(&uart_lock);
+	spin_unlock(&console_lock);
 }
 
 void puts(const char *s)
 {
-#ifdef CONFIG_SBI_CONSOLE
-	sbi_puts(s);
-#else
-	uart0_puts(s);
-#endif
+	if (use_dbcn)
+		sbi_puts(s);
+	else
+		uart0_puts(s);
 }
 
 /*
-- 
2.56.1

