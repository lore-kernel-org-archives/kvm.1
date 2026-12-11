Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015654;
	b=MpXbXZzQ3VnJPW6YNa8hViMHdgYJ1890DrOxJnJbz7XN+I3SR8ohBwmrYOEZHI+k54H3
	 ov0PmthkQ7uBSURgNHjYGV2NuhHSangDYMvdqtL9QmNrgb8qCDKI8Id2bUUuG+q9nkTA+
	 ojCkrHEzuNR8EsMwSwjixRah2wFcRuyZkBo+U3FscEmQOP8EeFIdJdTQ97u1ZKNL8JntE
	 Yi3pitXxq1h28RIKKUjBiXNQ++B4KhygoxvwdpbjHrH5uGwfwfzoQXXV9posy5UTfo/YE
	 6XXCVLC3x7pubsltY+ltOVrlTTCl2gTNE2VnvdVfUf2CdYF7IJy4kyrza++GYeK6fyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
	b=f+aDO6oAxFKiiBzDeRUjIhpEpsLKD2o/V7iSd6njrbCsS3bIU9gHYk9RwRY9BHe1QXNl
	 5ZJGLNvHy6/66kQ6FFeg8cgwGhUAay6OMX7mdIR+hthc1TpFllA0qdFplCTI89CIrJySI
	 Hfd1MbQrK2oDzUu5iPMSyRLpVTLVhff74g2wK5rTmQAFSSquxxDeR6toqkq/BEVtzoEvN
	 0tnH4qwdDaSZREhd7PgiBKrWwqp6YiINnVIEOnPS/mVbIP8ISxeEMp2zKxvMUAXiO5JxL
	 mBzRLQpTSA/DVwUebU/rFn/JdnO48KG+Pq8tTh8Cxk2+r3BXm24HIk6qP0rHkPFGNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFapDfbf;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5442B606A695
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5442B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFapDfbf
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso2130570eec.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015654; x=1797620454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
        b=LFapDfbfdIxGRJGb0iH3BPBK7OiaBxF2XMMK1lPiVFNWsNJwt2Rn4ndukwUUyC6Nbm
         mJq65rB/ZfFD0Y5Hi4hHJwMpveEc3SyN1I0k+j8OfUaFKDOb3R4tu9X8l0ogUvUIfJJc
         IAtdsy2ficmSrM2gHhSUmhdUMdqag9l0uoiN0AMGle7TOwLiKTQzYu+9q7BEofZaq35t
         ssSkOCAj4G3111NV0TPsUBRS3MNTzVtQHbocZnv+4K4B44nvxpaCMW5lkVrTUIQZsdZ6
         w1QW5GsNFFkh0TWWq5OhRxWYtQsSEZFJwwk4ZMdJHQhAyqWU+sZ7ECDH2A03R+unUF/E
         xf/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015654; x=1797620454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
        b=HF265QOsot2Y7I7TFtzzCfMLnMKfJikk3VtShXGCFZ2wEw1fzTsN537bOgmNs11ghC
         YFsG/g/X2OXLDY4zgeoCnDBEQUTi9Xlw6fPryP3avtxd25ez+834Nz4pKKj6xCN0AHJd
         4YDEcgCxJ9naXhDyRWzTBzNQsg3Koe650VuPi8YcnpEi8fWHoVjyZJNjC4Hef7M6DsrO
         Hte6epeeJv+29zIubN7Ml4hyN9C8dxP23ROX+9BA6fsYJTh4BzMQDnCwgcIur60KboIZ
         v6qNuUTSGukF+uDbSeCHNi9v87X1OG6bDredpim55zCOYnon3Fa9S/FrltSKex76fDbM
         ntnA==
X-Forwarded-Encrypted: i=1; AL+hErHkhct2wi0ED21NP8tMbn3GiSLBM4tbjwk8vHdVplk6z06da+hf8S6q9TGS9QMwYiQneTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZSM+cirW3S4XZkPs9+SuCU+l54PN69XacDNM+7oqcn4+XQC0K
	McK2BMNAfv0krHSsfpAkXGyBXJr+lGNr551rtIBOTgONBdl3e6D5+jeFofyWqexK5rtnWZ9tTeQ
	GQ4JQeATyIMc0duNEfyJsvcdNnw==
X-Received: from dybqf14.prod.google.com ([2002:a05:7301:648e:b0:386:af9c:96b6])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:3112:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389e3652278mr3687708eec.34.1797015653090;
 Fri, 11 Dec 2026 11:00:53 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:49 +0000
In-Reply-To: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190049.1029532-4-almasrymina@google.com>
Subject: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after clear_refs
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Content-Type: text/plain; charset="UTF-8"

Add a regression test in vfio_pci_device_test to verify that huge_fault
on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
to read-only via /proc/self/clear_refs ("4").

Read the runtime PMD hugepage size from sysfs, use
vfio_pci_find_mem_bar() to locate a verified memory-backed BAR of at
least PMD size, and inspect the BAR VMA in /proc/self/smaps to confirm
both huge-fault eligibility (THPeligible: 1) and active soft-dirty
tracking (VmFlags contains "sd" before clear_refs and is cleared
afterward) so unsupported configurations skip cleanly instead of
false-passing.

Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
verify both:

1. Read-then-write fault sequence after clear_refs, exercising in-place
   huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
2. Direct initial write fault on an unpopulated BAR VMA while
   VM_SOFTDIRTY remains cleared, exercising
   vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Suggested-by: Alex Williamson <alex@shazbot.org>
Cc: David Matlack <dmatlack@google.com>
Cc: Matt Evans <matt@ozlabs.org>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v3 -> v4:
- Verify soft-dirty support directly on the BAR VMA via /proc/self/smaps
  ("sd" present in VmFlags before clear_refs and cleared afterward)
  instead of relying on clear_refs write() returning -EINVAL, preventing
  false passes when CONFIG_MEM_SOFT_DIRTY is disabled, per Alex
  Williamson.
- Read runtime hpage_pmd_size from sysfs and verify THPeligible in smaps
  so the test requires a PMD-sized huge-fault-eligible BAR across page
  sizes and skips cleanly when THP / huge_fault is unavailable.
- Write and read back inverted/restored values on both sub-tests to
  verify the stores complete and leave BAR memory unchanged.
- Drop David Matlack's Reviewed-by tag given the changes since v3.

---
 .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
index 1b1baa1e1c85..54e11e226768 100644
--- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
@@ -1,10 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
 #include <fcntl.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
 
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 
+#include <linux/compiler.h>
 #include <linux/limits.h>
 #include <linux/pci_regs.h>
 #include <linux/sizes.h>
@@ -104,6 +109,153 @@ TEST_F(vfio_pci_device_test, validate_bars)
 	}
 }
 
+struct vma_smaps_info {
+	bool thp_eligible;
+	bool soft_dirty;
+};
+
+static int read_hpage_pmd_size(u64 *size)
+{
+	unsigned long long val;
+	FILE *f;
+	int ret;
+
+	f = fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");
+	if (!f)
+		return -errno;
+
+	ret = fscanf(f, "%llu", &val) == 1 ? 0 : -EINVAL;
+	VFIO_ASSERT_EQ(fclose(f), 0);
+	if (!ret)
+		*size = val;
+	return ret;
+}
+
+static int read_vma_smaps_info(void *vaddr, struct vma_smaps_info *info)
+{
+	unsigned long addr = (unsigned long)vaddr;
+	unsigned long start, end;
+	bool in_vma = false;
+	char *line = NULL;
+	int ret = -EINVAL;
+	size_t len = 0;
+	FILE *f;
+
+	memset(info, 0, sizeof(*info));
+
+	f = fopen("/proc/self/smaps", "r");
+	if (!f)
+		return -errno;
+
+	while (getline(&line, &len, f) != -1) {
+		unsigned int eligible;
+		char perms[5];
+
+		if (sscanf(line, "%lx-%lx %4s ", &start, &end, perms) == 3) {
+			if (in_vma)
+				break;
+			in_vma = addr >= start && addr < end;
+			continue;
+		}
+		if (!in_vma)
+			continue;
+
+		if (sscanf(line, "THPeligible: %u", &eligible) == 1) {
+			info->thp_eligible = !!eligible;
+			continue;
+		}
+		if (!strncmp(line, "VmFlags:", 8)) {
+			char *tok, *saveptr;
+
+			for (tok = strtok_r(line + 8, " \t\n", &saveptr); tok;
+			     tok = strtok_r(NULL, " \t\n", &saveptr)) {
+				if (!strcmp(tok, "sd")) {
+					info->soft_dirty = true;
+					break;
+				}
+			}
+			ret = 0;
+			break;
+		}
+	}
+
+	free(line);
+	VFIO_ASSERT_EQ(fclose(f), 0);
+	return ret;
+}
+
+static void zap_bar_mappings(struct vfio_pci_device *device)
+{
+	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
+	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
+}
+
+static void clear_soft_dirty_refs(void)
+{
+	int fd;
+
+	fd = open("/proc/self/clear_refs", O_WRONLY);
+	VFIO_ASSERT_GE(fd, 0);
+	VFIO_ASSERT_EQ(write(fd, "4\n", 2), 2);
+	VFIO_ASSERT_EQ(close(fd), 0);
+}
+
+TEST_F(vfio_pci_device_test, bar_write_fault_after_clear_refs)
+{
+	struct vfio_pci_mem_bar mem_bar;
+	struct vma_smaps_info smaps;
+	u64 pmd_size;
+	u32 *ptr;
+	u32 orig;
+	int ret;
+
+	ret = read_hpage_pmd_size(&pmd_size);
+	if (ret == -ENOENT)
+		SKIP(return, "Transparent huge pages unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	if (!vfio_pci_find_mem_bar(self->device, pmd_size, &mem_bar))
+		SKIP(return, "No memory-backed BAR >= 0x%llx on %s\n",
+		     (unsigned long long)pmd_size, device_bdf);
+
+	ret = read_vma_smaps_info(mem_bar.vaddr, &smaps);
+	if (ret == -ENOENT)
+		SKIP(return, "/proc/self/smaps unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	if (!smaps.thp_eligible)
+		SKIP(return, "BAR mapping not eligible for huge faults\n");
+	if (!smaps.soft_dirty)
+		SKIP(return, "soft-dirty tracking unsupported\n");
+
+	zap_bar_mappings(self->device);
+
+	clear_soft_dirty_refs();
+	ASSERT_EQ(0, read_vma_smaps_info(mem_bar.vaddr, &smaps));
+	ASSERT_FALSE(smaps.soft_dirty);
+
+	/*
+	 * clear_soft_dirty_refs() stripped write permissions from
+	 * vma->vm_page_prot on the unpopulated BAR mapping. Fault it read-only
+	 * first, then write to exercise in-place write-upgrade
+	 * (wp_huge_pmd/wp_huge_pud).
+	 */
+	ptr = mem_bar.vaddr;
+	orig = READ_ONCE(*ptr);
+	WRITE_ONCE(*ptr, ~orig);
+	ASSERT_EQ(~orig, READ_ONCE(*ptr));
+
+	/*
+	 * Zap the BAR PTEs/PMDs (VM_SOFTDIRTY remains clear on the BAR VMA)
+	 * and fault with an immediate store to exercise initial write
+	 * insertion (vmf_insert_pfn_pmd/pud with write=true).
+	 */
+	zap_bar_mappings(self->device);
+
+	WRITE_ONCE(*ptr, orig);
+	ASSERT_EQ(orig, READ_ONCE(*ptr));
+}
+
 FIXTURE(vfio_pci_irq_test) {
 	struct iommu *iommu;
 	struct vfio_pci_device *device;
-- 
2.56.1.987.g2ec0ab4260-goog

