Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666487;
	b=RTQEjDHYCcRaf9zZRSELdgksJ6oYLs4eKAjMrzSQ91/sG0TgkHvkMSRGKJ3Y6UCceGTv
	 lUAZZBzuqtdQUD1ZyW+gdM4hdWY+X4uqQsJijhLjf/4M/9Md0bd6TL/KWeJMoLwQHdPfU
	 v5f2YPhDJSI+TM9uY3YCjF1co4Cjq+U6yJqPofZ4iUEWtoAyw9s55uFOZ7pTx7LUDF8Og
	 gsfs9BxI2Ts+yuu1/V+W3GtKhwbIY2F3nQbQtLD9mFVhHO4gB391Z0ou+yz+zyW/sdNgZ
	 FgeWQMtMlEjTqe3L30EK6hDebXsbggduiat04kpBBF8SRmdV6tKW3xv8wVkuWwVECwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666487;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9q+HOCDK+wNPL69OuE3Js/WK/TGTTCQJKHQK5KgzSjU=;
	b=ewc/fnFocz0UlEObtw1Ri6l6NnY5a8xVQiABkJiFAcia4Lnlxfio2pcnioKz0M1cEy68
	 ESs5vul4riIyfL9Gh4NdJbQVmH7+RVzZ0y5bRBz0hJt9jli4xAljN49SD+xVcTzwFtwcj
	 JN2zP7FztHLyf3373hRTstxvZQF9+zXRveBWoUmaRDn2iIMWldJ4ZX/+r2aJGJ3MU6XhQ
	 9s7YubMNapylyyzHmb16qqxb4tJnWupBpw6Mx8HMt7JNsFL8XLXhbi12kLNC4SCwxLJZ/
	 +YRr/vN9FQQyEBizmzNeIVjcLAfZPThcpNVznhmrCr9wDgLzDVGUl96YWoQxOvQf3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fid7QPMm;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E58606A68D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 18:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E58606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fid7QPMm
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fhgui1dqYnlbKF/ecwjY0GBKPseX1W3H6Yx/P97D+hQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796666485; v=1; x=1797271285;
 b=fid7QPMmsGEUSeoE0gSproc07rNsVCRAgv/XTeoCs4R/nDHwE7VGNOdTX08SL6tmkGZoK+Se
 eVnYiUOZHx9mdMHs8TomG0wdaHmC77eAPP3sQgPw4houE5iSwCdZDsaaU63bQYTLS08bYbD3bjc
 mV7vYz0R5LS40ChgKPjfysWo=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1386796c16d93f66;
	Mon, 07 Dec 2026 18:01:25 +0000
X-Mizu-Trace-ID: 1386796c16d93f66
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Cc: wangxiang@iscas.ac.cn,
	pbonzini@redhat.com,
	thuth@redhat.com
Subject: [kvm-unit-tests PATCH v4 09/11] riscv: Initialize ISA extensions for all harts at CPU setup
Date: Mon,  7 Dec 2026 19:00:15 +0100
Message-ID: <20261207180017.421875-10-andrew.jones@linux.dev>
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

Move isa_init() from thread_info_init() into cpu_set_fdt() and
cpu_set_acpi().

thread_info_init() only promotes sscratch to the current hart's
thread_info. cpu_has_extension() reads cpus[].isa from the boot
hart, including for secondaries that have not started yet, so ISA
parsing has to happen while enumerating CPUs.

Signed-off-by: Xiang W <wangxiang@iscas.ac.cn>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 lib/riscv/processor.c |  1 -
 lib/riscv/setup.c     | 13 +++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/lib/riscv/processor.c b/lib/riscv/processor.c
index aa1ac417f1e9..4a520ef414ea 100644
--- a/lib/riscv/processor.c
+++ b/lib/riscv/processor.c
@@ -97,7 +97,6 @@ void thread_info_init(void)
 	unsigned long hartid = csr_read(CSR_SSCRATCH);
 	int cpu = hartid_to_cpu(hartid);
 
-	isa_init(&cpus[cpu]);
 	csr_write(CSR_SSCRATCH, &cpus[cpu]);
 }
 
diff --git a/lib/riscv/setup.c b/lib/riscv/setup.c
index 1dacdf519172..40e481ee3edb 100644
--- a/lib/riscv/setup.c
+++ b/lib/riscv/setup.c
@@ -17,6 +17,7 @@
 #include <on-cpus.h>
 #include <vmalloc.h>
 #include <asm/csr.h>
+#include <asm/isa.h>
 #include <asm/mmu.h>
 #include <asm/page.h>
 #include <asm/processor.h>
@@ -61,10 +62,13 @@ static int cpu_set_acpi(struct acpi_subtable_header *header)
 	cpus[cpu].hartid = intc->hart_id;
 	cpus[cpu].uid = intc->uid;
 
-	if (intc->flags & ACPI_MADT_ENABLED) {
-		if (!sbi_hart_get_status(cpus[cpu].hartid).error)
-			set_cpu_present(cpu, true);
-	}
+	if (!(intc->flags & ACPI_MADT_ENABLED))
+		return 0;
+
+	isa_init(&cpus[cpu]);
+
+	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
+		set_cpu_present(cpu, true);
 
 	return 0;
 }
@@ -78,6 +82,7 @@ static void cpu_set_fdt(int fdtnode __unused, u64 regval, void *info __unused)
 
 	cpus[cpu].cpu = cpu;
 	cpus[cpu].hartid = regval;
+	isa_init(&cpus[cpu]);
 
 	if (!sbi_hart_get_status(cpus[cpu].hartid).error)
 		set_cpu_present(cpu, true);
-- 
2.56.1

