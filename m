Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985324;
	b=326qeEp+HIvfPF1LrIqQ43JXennY5P4tZURTwa6OGD5tdHwEoa7S5Z2DKn8p94Dd4U6V
	 tb+JpzTZfjBNoLDMoNFGgszvGa24SK8FXNJHnmcrnZ/bLgHeWGlhbflrAezG3baVrhzjs
	 T3THysJa/AAtTsoxfm4wEHk0oE9qoLblsHR2NRyTeimQmGl4HwHA1zbwin6DIcoV/iAUg
	 B0J52U2VN8C5+pZdjim82FFpHewb2wVaP7lcR7dL+HV3WHb0dw9rVZLpc6v9X39Rj2Vl4
	 V38D/DERPSr+EroHLXAFFraYkAFaSDZq0yxI3JTAfABQnfV/3FR2/UEVRNmnjxpfpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wYHLUse6C9d19x7BqPRsswwy3ASRj6FJoLe9egHKAQ4=;
	b=CZ3lnGG5RZOuCIslKlGMuiZNcqLRT/O8cyUMmi9YocS//PmdzgW/wdJ0VKcA9I/8BIPm
	 VWfKdWQ20LwGHFEJX2BHDE8UDwAh/8yfZSZ0XQAUttM5QpFLf42c08+su3cAnNY9I0J/k
	 Pm79E6XlfZhUHNHYz6adfNZakQHXu/KJT68z74402E1MmMVYhwAssk5uvvgxRB7CyAVJ4
	 /DSAa3+ppotFHLLUXOsoR6jZlvEr0Z6u1S7ocCn0GwO7xRu8rWrhkalTru/1pB/amaUQw
	 /DsLnN96gKxiOpqhA/vyiMRUMWzryafgTHJgi5OapkrHjaFERhey0NkE789nAO7Wk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ChC1XPqr;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362C8606A682
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 00:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362C8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ChC1XPqr
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa7b42477so2121037eec.1
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 16:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985323; x=1798590123; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wYHLUse6C9d19x7BqPRsswwy3ASRj6FJoLe9egHKAQ4=;
        b=ChC1XPqrXrAmOlTleRiFMLya+QYjt1qKwiZXAjdTleCe7Mrcm/BKh+XpOUprpEzSB/
         k3lowWxhodfNS283To5e2wkvqHU6XBTPMGEjgI8XMJgHXUjBExoV0SiIhYTNhXakY06C
         iPNlH8NFRe6uFk7CuV28w2GKIPyzIHcDo2nHFcvniApMsFpbykeQmKq5sZIEv/1u/vOd
         CJboCpvYH5HgFl27u93iowKBxUk4Qb1K3lVjK1rIoKFxpkm6FUc2+1/agTADnqdBZoHG
         aY/WC4zs+4StMiSJTCytVKA/4YTSxkbvTGmSWq+U2d0rvsRDH/FFOsr/lyxxdaYa8is+
         GfSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985323; x=1798590123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wYHLUse6C9d19x7BqPRsswwy3ASRj6FJoLe9egHKAQ4=;
        b=La2Ph7wV3n45mscFsmw9HJt4h6GWHX25cEeuOXm3j0vraubT0dd8MGKbaBEUs6VDbc
         WpRks/py0q8pWqtMrMnyS0opguN7+8jsEqzxeHGzqY7PqIATSCodNBTZtpKhAWiiDboC
         W52SIRnnVUTHauBbancAEk5PRm2RhoA+V9eUMl6QXAKGRtvoVSqzFv4dpMFZhdF0RGW5
         bewjEkq5PcunUbJ3pyfOYUPSkoxUaf+JPWj7/aX6jMbKrQFpZ3atNExB2X5KrL8GoQgP
         Npw+SJ/KrxB8jqf+fp8iajlmM9cY4KhUWpO2RT1/5H8Ap2eBYdVqfGdLCNlPrRJ9/m65
         qujg==
X-Forwarded-Encrypted: i=1; AL+hErHCGfBUa3/Xc6Wmh2Dx2PvSjHaIGdjWxrrd/9K+hvwoQlsACEgNhOZQZyRxWeBMIGOZWaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcT3vy0ORmB6Usu3iBmlN8gJBTorXZl8nSFrzIoE/tmdYp/iyx
	gSB0Nxzb1d6FVXtdZjAMEVpwBzaXnfr8SfBHjYg1qdq3Z08A1OEDqVnHW5sgO4ZVvzjTuNfTBAt
	juha2JUZry/ZwB4fuktBCLyfuXQ==
X-Received: from dyjh33.prod.google.com ([2002:a05:7300:5621:b0:389:abb2:79e9])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr6150061eec.3.1797985322977;
 Tue, 22 Dec 2026 16:22:02 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:58 +0000
In-Reply-To: <20261223002159.724622-1-almasrymina@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223002159.724622-1-almasrymina@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223002159.724622-4-almasrymina@google.com>
Subject: [PATCH v5 3/4] vfio: selftests: Add procfs helpers for smaps and soft-dirty
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Add lib/procfs.c (and libvfio/procfs.h) alongside lib/sysfs.c with two
reusable helpers:

- procfs_smaps_info_get(): parses /proc/self/smaps for the VMA covering
  a virtual address and reports THPeligible and soft-dirty ("sd")
  VmFlags state.
- procfs_clear_soft_dirty(): writes "4" (CLEAR_REFS_SOFT_DIRTY) to
  /proc/self/clear_refs.

These will be used by vfio_pci_device_test to test BAR write faults
after clearing soft-dirty tracking.

Suggested-by: David Matlack <dmatlack@google.com>
Cc: David Matlack <dmatlack@google.com>
Cc: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- New patch factoring smaps and clear_refs procfs helpers out of
  vfio_pci_device_test into lib/procfs.c, per David Matlack.

---
 .../selftests/vfio/lib/include/libvfio.h      |  1 +
 .../vfio/lib/include/libvfio/procfs.h         | 15 +++
 tools/testing/selftests/vfio/lib/libvfio.mk   |  1 +
 tools/testing/selftests/vfio/lib/procfs.c     | 91 +++++++++++++++++++
 4 files changed, 108 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/procfs.h
 create mode 100644 tools/testing/selftests/vfio/lib/procfs.c

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio.h b/tools/testing/selftests/vfio/lib/include/libvfio.h
index 497105c0e268f..3523850a23bb4 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio.h
@@ -6,6 +6,7 @@
 #include <libvfio/iommu.h>
 #include <libvfio/iova_allocator.h>
 #include <libvfio/kmsg.h>
+#include <libvfio/procfs.h>
 #include <libvfio/sysfs.h>
 #include <libvfio/uuid.h>
 #include <libvfio/vfio_pci_device.h>
diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/procfs.h b/tools/testing/selftests/vfio/lib/include/libvfio/procfs.h
new file mode 100644
index 0000000000000..6782be42f8974
--- /dev/null
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/procfs.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_PROCFS_H
+#define SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_PROCFS_H
+
+#include <stdbool.h>
+
+struct procfs_smaps_info {
+	bool thp_eligible;
+	bool soft_dirty;
+};
+
+int procfs_smaps_info_get(void *vaddr, struct procfs_smaps_info *info);
+void procfs_clear_soft_dirty(void);
+
+#endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_PROCFS_H */
diff --git a/tools/testing/selftests/vfio/lib/libvfio.mk b/tools/testing/selftests/vfio/lib/libvfio.mk
index c9202665c7f07..7435301be8a15 100644
--- a/tools/testing/selftests/vfio/lib/libvfio.mk
+++ b/tools/testing/selftests/vfio/lib/libvfio.mk
@@ -7,6 +7,7 @@ LIBVFIO_C := iommu.c
 LIBVFIO_C += iova_allocator.c
 LIBVFIO_C += kmsg.c
 LIBVFIO_C += libvfio.c
+LIBVFIO_C += procfs.c
 LIBVFIO_C += sysfs.c
 LIBVFIO_C += uuid.c
 LIBVFIO_C += vfio_pci_device.c
diff --git a/tools/testing/selftests/vfio/lib/procfs.c b/tools/testing/selftests/vfio/lib/procfs.c
new file mode 100644
index 0000000000000..86bf5921d7fcd
--- /dev/null
+++ b/tools/testing/selftests/vfio/lib/procfs.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include <libvfio.h>
+
+/**
+ * procfs_smaps_info_get() - Read smaps metadata for the VMA containing @vaddr
+ * @vaddr: Virtual address inside the target VMA of the current process.
+ * @info: Output structure populated with parsed smaps fields.
+ *
+ * Parse /proc/self/smaps for the VMA covering @vaddr and populate @info
+ * (THPeligible and whether the "sd" soft-dirty flag is present in VmFlags).
+ *
+ * Return: 0 on success, -errno if /proc/self/smaps cannot be opened (e.g.
+ * -ENOENT when procfs smaps is unavailable), or -EINVAL if no matching VMA
+ * with a VmFlags line was found.
+ */
+int procfs_smaps_info_get(void *vaddr, struct procfs_smaps_info *info)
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
+/**
+ * procfs_clear_soft_dirty() - Clear soft-dirty tracking on all current VMAs
+ *
+ * Write "4" to /proc/self/clear_refs to clear soft-dirty bits across the
+ * current process's mappings. See Documentation/admin-guide/mm/soft-dirty.rst.
+ */
+void procfs_clear_soft_dirty(void)
+{
+	int fd;
+
+	fd = open("/proc/self/clear_refs", O_WRONLY);
+	VFIO_ASSERT_GE(fd, 0);
+	VFIO_ASSERT_EQ(write(fd, "4\n", 2), 2);
+	VFIO_ASSERT_EQ(close(fd), 0);
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

