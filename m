Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666478;
	b=QcULUV28npJ8pD1WoDs5aFScH5xbz939+gZtbTUcnyDqV483JJDHxpdkrPPkqFALP869
	 iiMq3XiFyt0jQlA/0sY/nA7nQccRPycK415BD+Dj4P5d5W715cCHRNvCVLJhHIeuDIQaB
	 2w4harwjQfNK2p8InWHYgVMUqcJUnoM7I+PhOMITtcWw2NjoV6msjxVGvYrGW5tf5zKqR
	 6QqnN+q7jsfAz9by+7DisbgHp/QMm8TJVrJJCIDX81ZXdj7RfSgbrRHqIzjcUWIHjTvdo
	 RCYJfnzGEs4miCakG9kGbmqUT1JsmrrrRjwLtp9vNlah2Yrfj5CqzcX62HP+f1qmpsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666478;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rs10CZnkb6iZjQ8qFsNr8WvRr/6tOvdUNGQLbaKpCCY=;
	b=1Lt06j1jdCGKnF2w1tVf3JXI28syKb/kLtFwXpN2v6j9d6f71EHDc9g6yngxgxZc8ij0
	 namfXW0glNroDmrfaQZqFDchaTCGKmUE8vQstpJ10iI7Q21Gvkn2Tm18Bm1PKvs+aHGKN
	 cYVoXHZUAS3Jguq0aJvQjyKzfZQnoCHbF03sC2JVfThWrg5gNyRMOUgsKncM26RqCbBNt
	 toehUKgJnNsUI9rUzmRCSSQ/YZP1nYjeB0VwBvzuEdQCrKfkxOffd2dTx3SIw56b125bH
	 vpUAX/uHMIITmjPbhUhBZeLHIu6inDtaeoShhpUKqUbvIMo5cF0tMs/81vAIsd+kB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RcccNp96;
	arc=none smtp.remote-ip=91.218.175.230
Received: from mta0.migadu.com (out-230.mta0.migadu.com [91.218.175.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BD7606A68A
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BD7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RcccNp96
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ANdvzXSEM3Tl+LiWluAX4uZapHCz+GtrrUIrs82/IZM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666476; v=1; x=1797271276;
 b=RcccNp96G+/6v/FTXdzNs49AbpofJbw0XlNMTjE3syAm06H2IWuAl6NkEx99LVBgxsOZfIWg
 1cdmXOmayDHiPeJOtSbgiIUYCsCwn4jrp0rE0zGESkSkF+Qu+vkO5cFxEY2foYOvxYsBpJ24wTy
 1xHtdhIWfHXPuyD9R6WPLgT8=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d10fc13ec83bcec;
	Mon, 07 Dec 2026 18:01:16 +0000
X-Mizu-Trace-ID: 1d10fc13ec83bcec
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 03/11] riscv: Initialize the ACPI RSDP from the EFI system table
Date: Mon,  7 Dec 2026 19:00:09 +0100
Message-ID: <20261207180017.421875-4-andrew.jones@linux.dev>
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

On EFI boots without a DT, ACPI table lookup needs a valid RSDP.
Fetch the ACPI 2.0 table from the EFI configuration table and
register it with set_efi_rsdp() before cpu_init() and
timer_get_frequency().

The RSDP lives in EFI_ACPI_RECLAIM_MEMORY, which the RISC-V
allocator does not reuse, so there is no need to copy it aside.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/setup.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/lib/riscv/setup.c b/lib/riscv/setup.c
index a30aa0c4cb80..5073ba1d5051 100644
--- a/lib/riscv/setup.c
+++ b/lib/riscv/setup.c
@@ -226,10 +226,31 @@ void setup(const void *fdt, phys_addr_t freemem_start)
 
 #ifdef CONFIG_EFI
 #include <efi.h>
+#include <acpi.h>
 
 extern unsigned long exception_vectors;
 extern unsigned long boot_hartid;
 
+static efi_status_t setup_rsdp(efi_bootinfo_t *efi_bootinfo __unused)
+{
+	efi_status_t status;
+	struct acpi_table_rsdp *rsdp;
+
+	/*
+	 * RSDP resides in an EFI_ACPI_RECLAIM_MEMORY region, which is not used
+	 * by kvm-unit-tests RISC-V memory allocator. So it is not necessary to
+	 * copy the data structure to another memory region to prevent
+	 * unintentional overwrite.
+	 */
+	status = efi_get_system_config_table(ACPI_20_TABLE_GUID, (void **)&rsdp);
+	if (status != EFI_SUCCESS)
+		return status;
+
+	set_efi_rsdp(rsdp);
+
+	return EFI_SUCCESS;
+}
+
 static efi_status_t efi_mem_init(efi_bootinfo_t *efi_bootinfo)
 {
 	struct mem_region *freemem_mr = NULL, *code, *data;
@@ -273,6 +294,12 @@ efi_status_t setup_efi(efi_bootinfo_t *efi_bootinfo)
 		return status;
 	}
 
+	status = setup_rsdp(efi_bootinfo);
+	if (status != EFI_SUCCESS && !dt_available()) {
+		printf("Cannot find RSDP in EFI system table\n");
+		return status;
+	}
+
 	cpu_init();
 	timer_get_frequency();
 	thread_info_init();
-- 
2.56.1

