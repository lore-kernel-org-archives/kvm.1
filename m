Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122108;
	b=BXxXtOmcNVsN+K69LlH1MkMvfaC35b3DLUHDZUmYXog77t6ORTzSDKbB9QqA3WZ4SdOm
	 1DTJmQ2cNvNKlbxaVTDloK2Bi7ncLFeRVeTq/1VXjzls8HPu6HjUJhu3l9gZ7R6zgY5pD
	 MzyjYjQsd4hFabNAWd6Jj873F2Gmay1LJR+SbXNV1x3LeVPcgJtxsMtn0eqIG1dpFgrlH
	 VpeonSCUhgEATK+fZQh2NQSW6DpOA/KhkcIDojPAcWyX89FOLkIKueWyc35fn8/kv8vah
	 /wJDVEp9Af5xDcitbOUq9TiFJmzWtCoW7lN8aTYA+xQXXhwiq8T0WNgqLHkovJEdAsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122108;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZNPdGRt76C/L0mATfNRef0Kf0hTJJxfjJDh7442gzU=;
	b=SKeV8afhhOjAO4LCAb3yip04wQDtDm9BTofut69u4hxsKsrTMrQ+MjCNT4UthlpJeAlh
	 l3YL+fUgYR0Np165NQJ8vM4hW3beuBWOV4+Kajapv/9mj3yyuM1slyBdIIhFwMJmpTCAL
	 svAhbgegxGCBaasWk5hn80NNMBlk0Zs7+zfhXRQoSJcWkVorEoPo1squio0fCt2tZvYjk
	 OyRwBKW+Gt0zPRxueUG3HV15oQSorKRBk4+mg2R/7xKMjFtvtvZrC09jffAjBThA5syDA
	 QC0yvqfm3hTEs++CnObvZbM4P11hAjoCF6kjVfsEnhgKHZeY9qOlpxJ4HJgnvaizJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wn+RFmsQ;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708F3606A336;
	Thu, 24 Dec 2026 14:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Wn+RFmsQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798122098; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eZNPdGRt76C/L0mATfNRef0Kf0hTJJxfjJDh7442gzU=;
	b=Wn+RFmsQa8HKlCsYmUEh/D+TSeNrdzGsdqVKyWkaAFlol73qwT8hKx+fD38kY3Tg5f7nrIqt6O/xsyCL3218agjM5+w0FRm/n/7NP57zuv2nJAxLbWpCs1dk1qUfMD8b9UAHfxaj0E3FVQoQ2RB3PCtvlo/brBOGMcV1UURMh4w=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=18;SR=0;TI=SMTPD_---0XITJp7l_1798122096;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XITJp7l_1798122096 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 22:21:36 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: sarunkod@amd.com
Cc: bp@alien8.de,
	dave.hansen@linux.intel.com,
	guanghuifeng@linux.alibaba.com,
	hpa@zytor.com,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	robin.murphy@arm.com,
	seanjc@google.com,
	suravee.suthikulpanit@amd.com,
	tglx@kernel.org,
	vasant.hegde@amd.com,
	will@kernel.org,
	x86@kernel.org
Subject: [PATCH v3 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
Date: Thu, 24 Dec 2026 22:21:03 +0800
Message-ID: <20261224142104.411607-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
References: <20261224142104.411607-1-guanghuifeng@linux.alibaba.com>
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

When the GA log overflows, the IOMMU discards new log entries but still
updates the vAPIC backing page IRR (IOMMU spec 48882 Rev 3.10, MMIO
Offset 2020h[GALOverflow]), so the interrupt itself is not lost.  What
is lost is the wakeup notification carried by the discarded entry: the
target vCPU may be blocked and nothing tells KVM to wake it.
Restarting the log alone never recovers those wakeups, a gap left by
commit af47b0a24058 ("iommu/amd: Handle GALog overflows").

Add amd_iommu_register_ga_log_overflow_notifier() and wrap the GA
overflow handler to notify KVM unconditionally after the restart
attempt, so the discarded wakeups are compensated either way.  The
notifier is RCU-protected, and synchronize_rcu() in the unregister path
waits for in-flight GA log IRQ handlers before the callback goes away.

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
v2:
- Move __rcu onto the pointer type to fix sparse address-space warnings
  on rcu_assign_pointer()/rcu_dereference() (kernel test robot).
- Simplify commit message.

 drivers/iommu/amd/iommu.c | 31 ++++++++++++++++++++++++++++++-
 include/linux/amd-iommu.h |  4 ++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 82217d28f12b..25246231ea2e 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -25,6 +25,7 @@
 #include <linux/delay.h>
 #include <linux/amd-iommu.h>
 #include <linux/notifier.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/irq.h>
 #include <linux/irqchip/irq-msi-lib.h>
@@ -1030,6 +1031,34 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 }
 EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
 
+static void (__rcu *iommu_ga_log_overflow_notifier)(void);
+
+void amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void))
+{
+	rcu_assign_pointer(iommu_ga_log_overflow_notifier, notifier);
+	if (!notifier)
+		synchronize_rcu();
+}
+EXPORT_SYMBOL_GPL(amd_iommu_register_ga_log_overflow_notifier);
+
+static void iommu_notify_ga_log_overflow(void)
+{
+	void (*notifier)(void);
+
+	rcu_read_lock();
+	notifier = rcu_dereference(iommu_ga_log_overflow_notifier);
+	if (notifier)
+		notifier();
+	rcu_read_unlock();
+}
+
+static void amd_iommu_ga_log_overflow_handler(struct amd_iommu *iommu)
+{
+	amd_iommu_restart_ga_log(iommu);
+	/* Dropped entries still leave their interrupts pending in vAPIC IRR. */
+	iommu_notify_ga_log_overflow();
+}
+
 static void iommu_poll_ga_log(struct amd_iommu *iommu)
 {
 	u32 head, tail;
@@ -1160,7 +1189,7 @@ irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
 #ifdef CONFIG_IRQ_REMAP
 	amd_iommu_handle_irq(data, "GA", MMIO_STATUS_GALOG_INT_MASK,
 			     MMIO_STATUS_GALOG_OVERFLOW_MASK,
-			     iommu_poll_ga_log, amd_iommu_restart_ga_log);
+			     iommu_poll_ga_log, amd_iommu_ga_log_overflow_handler);
 #endif
 
 	return IRQ_HANDLED;
diff --git a/include/linux/amd-iommu.h b/include/linux/amd-iommu.h
index 5c9dcf720f84..dd3df4bbfaea 100644
--- a/include/linux/amd-iommu.h
+++ b/include/linux/amd-iommu.h
@@ -29,6 +29,7 @@ static inline void amd_iommu_detect(void) { }
 
 /* IOMMU AVIC Function */
 extern int amd_iommu_register_ga_log_notifier(int (*notifier)(u32));
+void amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void));
 
 extern int amd_iommu_update_ga(void *data, int cpu, bool ga_log_intr);
 extern int amd_iommu_activate_guest_mode(void *data, int cpu, bool ga_log_intr);
@@ -42,6 +43,9 @@ amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 	return 0;
 }
 
+static inline void
+amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void)) { }
+
 static inline int amd_iommu_update_ga(void *data, int cpu, bool ga_log_intr)
 {
 	return 0;
-- 
2.43.7

