Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666476;
	b=1nIsUEYT/hQ/Dd4DUPslL1S6z0zYz68dYBXiztNN7bDB2nEEXaycTawvBBhrRL5m5OAP
	 DLirtqbWIsDODUemLahkpIeAKFpnlYhakIYBTtuHCcWYv1uXhsyN5jABaxML2hEbpA9TP
	 R35Sdtwm31IOEbPbuWBpy2RQ5jyTiXLu03P+85ep8Nv0q7Zb+VovMuYmc29P6wBCVoncZ
	 CYDAHiH8/46Ll+3F61eG3+TRZ5iHk9x32EIAFjoAazfkq0k98PvUf1YEs7GJYhN+J6Ytp
	 +CbwSqzVZ20j1Tqw+3bti83UwEu71VXlSy5Qn/lnklnLYJugBv9q1mOKeYPwKp1/fzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666476;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F3ENFEuW/gBlzlNJE+7uDLUVAOeI5y7Eh3AGORhQLgY=;
	b=rRuhNFSoGVaFTmbSPCq6vMkOEtuJoPG1h3MIOUFC6WSuXqEZqmGMQ8Yb+72wRsZVugm1
	 lssDsd2cK4EEhuq6hZ0ljLsdlVJCArxChnZecCVgTTmSVN+gf1DYiNFDHI089BTtC8suz
	 0N04BRznAULutp/NYtkK1xImzBFQ2RD1YJ1nm3krJfrWDXjWjzo34XXKtVmA2qC+/gHhh
	 HrzXpFKDluBwNdo6QGtQK2HqDwkkKsWTzbeUp9dP42jojq5PiEsW1xwOJwiaUKGirT25w
	 pqsZHqSKj74pLziUqRx5ZgUzZnpt6mKi3LYnm5LfVgUvoZHZQfK1GE3nA24pRLx0LDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=umKiIOJr;
	arc=none smtp.remote-ip=95.215.58.74
Received: from mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0534606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0534606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=umKiIOJr
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KPakIVUUX1nFfkc8alAOkVWcor08mfUYznoZ7rK50es=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666473; v=1; x=1797271273;
 b=umKiIOJrOhw0LMm04QDGrsmVKYWGWsxums9Y8OUBsfYiSfLgSqhld39PRBp1NS8r/Q3UCXXP
 oYVHypgmH7P4EwN+ZORCl9K4KcnAc/yYAjEM5FiWVvb22LItT4Mf+54W7ZOfjz9+rz7oKZ44XP2
 8lj3GQlTU+FLp9BlQpNJoeU4=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d19ecd398fc2e52f;
	Mon, 07 Dec 2026 18:01:13 +0000
X-Mizu-Trace-ID: d19ecd398fc2e52f
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 01/11] acpi: Provide acpi_available
Date: Mon,  7 Dec 2026 19:00:07 +0100
Message-ID: <20261207180017.421875-2-andrew.jones@linux.dev>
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

Both ACPI and a DT may be present. For example, firmware may provide
ACPI tables for hardware discovery and a DT with initrd information in
/chosen. Provide acpi_available() to determine when to use ACPI.

Opportunistically make efi_rsdp static since it's not directly accessed
outside acpi.c and shouldn't be.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/acpi.c | 18 ++++++++++++++----
 lib/acpi.h |  6 ++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/lib/acpi.c b/lib/acpi.c
index 0440cddb9b54..168ec736845c 100644
--- a/lib/acpi.c
+++ b/lib/acpi.c
@@ -1,8 +1,8 @@
 #include "libcflat.h"
 #include "acpi.h"
 
-#ifdef CONFIG_EFI
-struct acpi_table_rsdp *efi_rsdp = NULL;
+#if defined(CONFIG_EFI)
+static struct acpi_table_rsdp *efi_rsdp;
 
 void set_efi_rsdp(struct acpi_table_rsdp *rsdp)
 {
@@ -16,7 +16,12 @@ static struct acpi_table_rsdp *get_rsdp(void)
 
 	return efi_rsdp;
 }
-#else
+
+bool acpi_available(void)
+{
+	return efi_rsdp != NULL;
+}
+#elif defined(__i386__) || defined(__x86_64__)
 static struct acpi_table_rsdp *get_rsdp(void)
 {
 	struct acpi_table_rsdp *rsdp;
@@ -33,7 +38,12 @@ static struct acpi_table_rsdp *get_rsdp(void)
 
 	return rsdp;
 }
-#endif /* CONFIG_EFI */
+
+bool acpi_available(void)
+{
+	return get_rsdp() != NULL;
+}
+#endif
 
 void *find_acpi_table_addr(u32 sig)
 {
diff --git a/lib/acpi.h b/lib/acpi.h
index a62cd3a96c53..f0f4dbd163af 100644
--- a/lib/acpi.h
+++ b/lib/acpi.h
@@ -307,4 +307,10 @@ void set_efi_rsdp(struct acpi_table_rsdp *rsdp);
 void *find_acpi_table_addr(u32 sig);
 int acpi_table_parse_madt(enum acpi_madt_type mtype, acpi_table_handler handler);
 
+#if defined(CONFIG_EFI) || defined(__i386__) || defined(__x86_64__)
+bool acpi_available(void);
+#else
+static inline bool acpi_available(void) { return false; }
+#endif
+
 #endif
-- 
2.56.1

