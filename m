Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452787;
	b=QI+vH1haqnyFM9CHWKthNDzxn1wnrDPIj+1a41omQlaLRHDsVEkuavx20uEqh5TiHAHE
	 HlH0yyMjzawtGVNZ3xicrEAyJmW2f1uTtqCkpFpnraZeiXAbZUuTPK7iqwJKRODJZFrOW
	 uwfiNUscfogidhKGb3JdMiLxV+MVE4GOHOp+0VAgbAFHZ65TWk3Z3qD3qo4+2N0RVRfw5
	 TrnAfdlGmXUVNyRzZ2hsO4rTYTZgbbX6tSiTiJPle8iQ/1Fvh5d5uuOUmdGPD3djh/3ex
	 QGGV2KYOMJXFJszYEg2ZEur4Pdii2GzvpsGY02jPO308Bwm7vu5EzGUpVV0iH25Pjpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=H0xLIxED1q9EESGiHq4ILDZ7Tp126BGfeZVCbrTk4aA=;
	b=EzaAqhr9PPAt2TmJb+D04Hit+CuV1YOuTJC64o8JYKnGK9iu/vrFjYs2CqihDyRvWfXE
	 V8YJ//ipceh5XJ3Lic5PiiYkO1VeYsxGSUYycrxlXiIEHR75WwLHGt66seUzUEiLKET2P
	 QVf96Tkv9KisR2OJqfZXmYDlDK0PJl4VvJahT/e6EcfITQ/oxnT2qYXvbzEtwHKl2ahT4
	 MSYe6BU4KUJ8fU1HVojHyzhB4QiQDY71MoHKNCFDTSRBp9P9LmT3Aghs0m1HJhnpKds6P
	 0A1STQcSWiyiI8etWql01GZpBy5pZ9qGF4KyZN8ZK+Fm+DgUKrO+xCtwZlReaHWZDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEyjVXOA;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F32F606A685
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 20:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F32F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aaronlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEyjVXOA
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2923580eec.0
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797452782; x=1798057582; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0xLIxED1q9EESGiHq4ILDZ7Tp126BGfeZVCbrTk4aA=;
        b=KEyjVXOAZnSFwXWQfg5FWJaNGz8XSAJl4h/zbu62eRLU0FvkMNZi1oDHX/lN4/0unH
         L6pRyV9tsMZvxvdNGXEmUkn9zgPB463nh1gIkp6bloEmg1R8/uWdvguCqEAzOBxqSqks
         8GyWmR2I6Zgdvpu7ISUE2V7O3g8ldZe2hMqj9lUm/FcIL9Ex6MiRt118sWzD6n6MVdgu
         uQZ/12g8pgJmKTRCNBttVjpD3JtnkVTV3Oy5VLTGq82K/ahgQ7LwZIcg0+/BoK4M8Ax6
         efJeM4qxTchJWKksJiUvOATAtwyVewl/syrvh+tCcEzeiZzY2/BKAtcVY3ydyCwYlmx6
         Yflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452782; x=1798057582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0xLIxED1q9EESGiHq4ILDZ7Tp126BGfeZVCbrTk4aA=;
        b=PR0j1l5fHHouYBi3iMum3p0eVaCj9tzVDMTnRNrbxzR2h9rasvwchBsDw51O3xL5v0
         IA27vNdOsrAOzgjU9vj4a0RwMM9EHP9vArC7a6d7eV4sV5luYP8dqymOo4FCG8S710bF
         SK4iIoLW0rA307ge7co5mHQFAXDoT5L5pZX9F4XCAqz7HIwisAl1sfMZNScAXtiloEzs
         gQnOlcI7HbsbCHkseAW6mAyPoTdaZm52aT7zpEPprfyYMcF9ayFmVx0BAGo0OrtGIMMr
         +5MKtELHrAd9S7cpHzKoNAeHbHLSsJ4NdX1+ptiKAKQUwvX1i9chrrwrNwqXMX4DY2yk
         d7Kg==
X-Forwarded-Encrypted: i=1; AL+hErE4fYf11qhkXHgzK/uAbAAr/5Rn+Z8eU6OaKKAXL7qjlUkmlISe7/FxjIGCDL1lzM1fKEU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY4c2y41wsQAx76gj5dW/PqLK6avtWhGxwsSxtw2aKhGfODYSl
	a59oBF4e/zmF6paMHFAvMDXkRi/M9WI3KHzeW8Pc1iKNuFe6gwrF7xJdrhV14KxDZPQuu047vEf
	cHUbp3cT3+BG/jGjLQB7kYA==
X-Received: from dyab17.prod.google.com ([2002:a05:693c:8311:b0:36a:ead:4dcc])
 (user=aaronlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:5f09:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a57668758mr3731410eec.12.1797452781164;
 Wed, 16 Dec 2026 12:26:21 -0800 (PST)
Date: Wed, 16 Dec 2026 20:25:55 +0000
In-Reply-To: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216202556.4078576-1-aaronlewis@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216202556.4078576-6-aaronlewis@google.com>
Subject: [PATCH v2 5/5] vfio: selftests: Add vfio_dma_mapping_devdax_test
From: Aaron Lewis <aaronlewis@google.com>
To: alex@shazbot.org, kvm@vger.kernel.org
Cc: vipinsh@google.com, jgg@nvidia.com, dmatlack@google.com, 
	Aaron Lewis <aaronlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a new VFIO selftest, vfio_dma_mapping_devdax_test, to verify GUP
pin/unpin balance and RLIMIT_MEMLOCK (VmLck) accounting for reserved
GUP-pinned memory (DevDax) on VFIO Type1 IOMMUs (vfio_type1_iommu and
vfio_type1v2_iommu).

Include both a pure DevDax mapping test and six mixed-mapping tests
combining DevDax, /dev/mem (VM_PFNMAP), and anonymous memory within a
single VFIO_IOMMU_MAP_DMA region across different boundary layouts,
including physically discontiguous /dev/mem pages to exercise adjacent
PFNMAP range coalescing and separated /dev/mem pages to exercise
multi-node range tracking:

  - devdax
  - devdax_then_devmem
  - devmem_then_devdax
  - devdax_devmem_anon
  - devdax_devmem_devdax
  - devmem_coalesce_then_devdax
  - devmem_devdax_devmem

Each test runs three map/unmap cycles and verifies that per-process
VmLck (/proc/self/status) tracks the expected GUP-pinned bytes and
returns to baseline after unmap, and that the /proc/vmstat FOLL_PIN
counters (nr_foll_pin_acquired and nr_foll_pin_released, which track
long-term GUP pins) each advance by at least the expected number of
GUP-pinned pages. Because /proc/vmstat is system-wide and concurrent
activity on the host can add noise, the FOLL_PIN checks assert relative
lower bounds (>= expected) rather than exact equality.

Configure the DevDax path with VFIO_SELFTESTS_DEVDAX (defaulting to
/dev/dax0.0) and, for the mixed tests, set VFIO_SELFTESTS_DEVMEM_OFFSET
to the physical address of at least two reserved pages accessible via
/dev/mem. Tests skip cleanly when the required backing is unavailable.

Signed-off-by: Aaron Lewis <aaronlewis@google.com>
---
 tools/testing/selftests/vfio/Makefile         |   1 +
 .../vfio/vfio_dma_mapping_devdax_test.c       | 493 ++++++++++++++++++
 2 files changed, 494 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c

diff --git a/tools/testing/selftests/vfio/Makefile b/tools/testing/selftests/vfio/Makefile
index 6484af121bfb..63d7b7d5fafe 100644
--- a/tools/testing/selftests/vfio/Makefile
+++ b/tools/testing/selftests/vfio/Makefile
@@ -7,6 +7,7 @@ else
 
 CFLAGS = $(KHDR_INCLUDES)
 TEST_GEN_PROGS += vfio_dma_mapping_test
+TEST_GEN_PROGS += vfio_dma_mapping_devdax_test
 TEST_GEN_PROGS += vfio_dma_mapping_mmio_test
 TEST_GEN_PROGS += vfio_iommufd_setup_test
 TEST_GEN_PROGS += vfio_pci_device_test
diff --git a/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c b/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c
new file mode 100644
index 000000000000..c059974d1f66
--- /dev/null
+++ b/tools/testing/selftests/vfio/vfio_dma_mapping_devdax_test.c
@@ -0,0 +1,493 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include <linux/limits.h>
+#include <linux/mman.h>
+#include <linux/sizes.h>
+
+#include <libvfio.h>
+
+#include "kselftest_harness.h"
+
+static const char *device_bdf;
+
+static u64 read_vmlck_kb(void)
+{
+	char line[256];
+	u64 val = 0;
+	FILE *file;
+
+	file = fopen("/proc/self/status", "r");
+	VFIO_ASSERT_NOT_NULL(file, "fopen(/proc/self/status) failed");
+
+	while (fgets(line, sizeof(line), file)) {
+		if (!strncmp(line, "VmLck:", 6)) {
+			int ret = sscanf(line + 6, "%" SCNu64, &val);
+
+			VFIO_ASSERT_EQ(ret, 1);
+			break;
+		}
+	}
+
+	fclose(file);
+	return val;
+}
+
+static bool read_foll_pin_stats(u64 *acquired, u64 *released)
+{
+	bool got_acq = false, got_rel = false;
+	char line[256];
+	FILE *file;
+	int fd;
+
+	fd = open("/proc/sys/vm/stat_refresh", O_WRONLY);
+	if (fd != -1) {
+		if (write(fd, "1\n", 2) < 0)
+			ksft_print_msg("stat_refresh failed: %s\n",
+				       strerror(errno));
+		close(fd);
+	}
+
+	file = fopen("/proc/vmstat", "r");
+	if (!file)
+		return false;
+
+	while (fgets(line, sizeof(line), file)) {
+		if (!strncmp(line, "nr_foll_pin_acquired ", 21)) {
+			if (sscanf(line + 21, "%" SCNu64, acquired) == 1)
+				got_acq = true;
+		} else if (!strncmp(line, "nr_foll_pin_released ", 21)) {
+			if (sscanf(line + 21, "%" SCNu64, released) == 1)
+				got_rel = true;
+		}
+		if (got_acq && got_rel)
+			break;
+	}
+
+	fclose(file);
+	return got_acq && got_rel;
+}
+
+static bool read_sysfs_u64(const char *path, u64 *val)
+{
+	FILE *file;
+	int ret;
+
+	file = fopen(path, "r");
+	if (!file)
+		return false;
+
+	ret = fscanf(file, "%" SCNu64, val);
+	fclose(file);
+	return ret == 1;
+}
+
+static u64 read_devdax_align(int fd)
+{
+	char path[PATH_MAX];
+	u64 align = SZ_2M;
+	struct stat st;
+
+	if (!fstat(fd, &st) && S_ISCHR(st.st_mode)) {
+		snprintf_assert(path, sizeof(path),
+				"/sys/dev/char/%u:%u/align",
+				major(st.st_rdev), minor(st.st_rdev));
+		read_sysfs_u64(path, &align);
+	}
+
+	if (align < (u64)getpagesize())
+		align = getpagesize();
+
+	return align;
+}
+
+/*
+ * Verify GUP pinning/unpinning and RLIMIT_MEMLOCK (VmLck) accounting for
+ * reserved GUP-pinned memory (DevDax) alone and mixed with VM_PFNMAP (/dev/mem)
+ * in a single VFIO Type1 DMA mapping.
+ *
+ * Set VFIO_SELFTESTS_DEVDAX to the DevDax device path (default: /dev/dax0.0).
+ * For the mixed-mapping tests, also set VFIO_SELFTESTS_DEVMEM_OFFSET to the
+ * physical address of at least two reserved pages accessible via /dev/mem
+ * (e.g. a memmap=4M$0x340000000 hole).
+ */
+FIXTURE(vfio_dma_mapping_devdax_test) {
+	struct iommu *iommu;
+	struct vfio_pci_device *device;
+	struct iova_allocator *iova_allocator;
+	int dax_fd;
+	int devmem_fd;
+	u64 dax_align;
+	u64 dax_size;
+	off_t devmem_offset;
+};
+
+FIXTURE_VARIANT(vfio_dma_mapping_devdax_test) {
+	const char *iommu_mode;
+};
+
+FIXTURE_VARIANT_ADD(vfio_dma_mapping_devdax_test, vfio_type1_iommu) {
+	.iommu_mode = MODE_VFIO_TYPE1_IOMMU,
+};
+
+FIXTURE_VARIANT_ADD(vfio_dma_mapping_devdax_test, vfio_type1v2_iommu) {
+	.iommu_mode = MODE_VFIO_TYPE1V2_IOMMU,
+};
+
+FIXTURE_SETUP(vfio_dma_mapping_devdax_test)
+{
+	const char *dax_path;
+
+	self->iommu = NULL;
+	self->device = NULL;
+	self->iova_allocator = NULL;
+	self->dax_fd = -1;
+	self->devmem_fd = -1;
+
+	SKIP_IF_IOMMU_MODE_UNAVAILABLE(return, variant->iommu_mode);
+
+	dax_path = getenv("VFIO_SELFTESTS_DEVDAX") ?: "/dev/dax0.0";
+	self->dax_fd = open(dax_path, O_RDWR);
+	if (self->dax_fd == -1)
+		SKIP(return, "open(%s) failed: %s (%d)",
+		     dax_path, strerror(errno), errno);
+
+	self->dax_align = read_devdax_align(self->dax_fd);
+	self->dax_size = self->dax_align;
+
+	self->iommu = iommu_init(variant->iommu_mode);
+	self->device = vfio_pci_device_init(device_bdf, self->iommu);
+	self->iova_allocator = iova_allocator_init(self->iommu);
+}
+
+FIXTURE_TEARDOWN(vfio_dma_mapping_devdax_test)
+{
+	if (self->iova_allocator)
+		iova_allocator_cleanup(self->iova_allocator);
+	if (self->device)
+		vfio_pci_device_cleanup(self->device);
+	if (self->iommu)
+		iommu_cleanup(self->iommu);
+	if (self->devmem_fd != -1)
+		close(self->devmem_fd);
+	if (self->dax_fd != -1)
+		close(self->dax_fd);
+}
+
+static bool setup_devmem(struct __test_metadata *_metadata,
+			 FIXTURE_DATA(vfio_dma_mapping_devdax_test) *self)
+{
+	const char *env = getenv("VFIO_SELFTESTS_DEVMEM_OFFSET");
+
+	if (!env)
+		SKIP(return false, "VFIO_SELFTESTS_DEVMEM_OFFSET not set");
+	self->devmem_offset = strtoull(env, NULL, 0);
+
+	self->devmem_fd = open("/dev/mem", O_RDWR);
+	if (self->devmem_fd == -1)
+		SKIP(return false, "open(/dev/mem) failed: %s (%d)",
+		     strerror(errno), errno);
+
+	return true;
+}
+
+static void run_devdax_map_unmap(struct __test_metadata *_metadata,
+				 FIXTURE_DATA(vfio_dma_mapping_devdax_test) *self,
+				 void *vaddr, u64 total_size,
+				 u64 expected_gup_bytes)
+{
+	const u64 expected_gup_pages = expected_gup_bytes / getpagesize();
+	struct dma_region region = {
+		.vaddr = vaddr,
+		.iova = iova_allocator_alloc(self->iova_allocator, total_size),
+		.size = total_size,
+	};
+
+	for (int i = 0; i < 3; i++) {
+		u64 acq0 = 0, rel0 = 0, acq1 = 0, rel1 = 0, acq2 = 0, rel2 = 0;
+		u64 vmlck_before, vmlck_mapped, vmlck_after;
+		bool have_vmstat;
+		u64 unmapped;
+		int rc;
+
+		vmlck_before = read_vmlck_kb();
+		have_vmstat = read_foll_pin_stats(&acq0, &rel0);
+
+		iommu_map(self->iommu, &region);
+		vmlck_mapped = read_vmlck_kb();
+		if (have_vmstat)
+			read_foll_pin_stats(&acq1, &rel1);
+
+		ASSERT_EQ(region.iova, to_iova(self->device, region.vaddr));
+
+		rc = __iommu_unmap(self->iommu, &region, &unmapped);
+		ASSERT_EQ(rc, 0);
+		ASSERT_EQ(unmapped, region.size);
+		ASSERT_NE(0, __to_iova(self->device, region.vaddr, NULL));
+
+		vmlck_after = read_vmlck_kb();
+		if (have_vmstat)
+			read_foll_pin_stats(&acq2, &rel2);
+
+		printf("[iter %d] VmLck (kB): before=%" PRIu64 " mapped=%" PRIu64
+		       " after=%" PRIu64 " (expected_delta=%" PRIu64 ")\n",
+		       i, vmlck_before, vmlck_mapped, vmlck_after,
+		       expected_gup_bytes / SZ_1K);
+		if (have_vmstat)
+			printf("[iter %d] foll_pin: acquired=+%" PRIu64
+			       " released=+%" PRIu64 " (expected>=%" PRIu64 ")\n",
+			       i, acq2 - acq0, rel2 - rel0,
+			       expected_gup_pages);
+
+		ASSERT_EQ(vmlck_mapped,
+			  vmlck_before + expected_gup_bytes / SZ_1K);
+		ASSERT_EQ(vmlck_after, vmlck_before);
+		if (have_vmstat) {
+			ASSERT_GE(acq1 - acq0, expected_gup_pages);
+			ASSERT_GE(rel2 - rel0, expected_gup_pages);
+		}
+	}
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devdax)
+{
+	void *vaddr;
+
+	/* DevDax (reserved GUP-pinned) */
+	vaddr = mmap(NULL, self->dax_size, PROT_READ | PROT_WRITE,
+		     MAP_SYNC | MAP_SHARED_VALIDATE, self->dax_fd, 0);
+	ASSERT_NE(vaddr, MAP_FAILED);
+
+	run_devdax_map_unmap(_metadata, self, vaddr, self->dax_size,
+			     self->dax_size);
+
+	ASSERT_EQ(munmap(vaddr, self->dax_size), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devdax_then_devmem)
+{
+	const u64 pg = getpagesize();
+	const u64 total = self->dax_size + pg;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	/* Reserve VA range aligned for DevDax at offset 0 */
+	base = mmap_reserve(total, self->dax_align, 0);
+
+	/* DevDax (reserved GUP-pinned) */
+	p = mmap(base, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base);
+
+	/* /dev/mem (VM_PFNMAP) following DevDax */
+	p = mmap(base + self->dax_size, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base + self->dax_size);
+
+	run_devdax_map_unmap(_metadata, self, base, total, self->dax_size);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devmem_then_devdax)
+{
+	const u64 pg = getpagesize();
+	const u64 total = pg + self->dax_size;
+	const u64 va_off = (self->dax_align - pg) % self->dax_align;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	/* Reserve VA range so base + pg is aligned for DevDax */
+	base = mmap_reserve(total, self->dax_align, va_off);
+
+	/* /dev/mem (VM_PFNMAP) at start */
+	p = mmap(base, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base);
+
+	/* DevDax (reserved GUP-pinned) following /dev/mem */
+	p = mmap(base + pg, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base + pg);
+
+	run_devdax_map_unmap(_metadata, self, base, total, self->dax_size);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devdax_devmem_anon)
+{
+	const u64 pg = getpagesize();
+	const u64 total = self->dax_size + 2 * pg;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	/* Reserve VA range aligned for DevDax at offset 0 */
+	base = mmap_reserve(total, self->dax_align, 0);
+
+	/* DevDax (reserved GUP-pinned) */
+	p = mmap(base, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base);
+
+	/* /dev/mem (VM_PFNMAP) in the middle */
+	p = mmap(base + self->dax_size, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base + self->dax_size);
+
+	/* Anonymous RAM (normal GUP-pinned) at end */
+	p = mmap(base + self->dax_size + pg, pg, PROT_READ | PROT_WRITE,
+		 MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
+	ASSERT_EQ(p, base + self->dax_size + pg);
+
+	run_devdax_map_unmap(_metadata, self, base, total, self->dax_size + pg);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devdax_devmem_devdax)
+{
+	const u64 pg = getpagesize();
+	const u64 pad = self->dax_align - pg;
+	const u64 total = 2 * self->dax_size + self->dax_align;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	if (pad > SZ_64M)
+		SKIP(return, "DevDax alignment (0x%" PRIx64 ") too large for anon pad",
+		     self->dax_align);
+
+	/* Reserve VA range aligned for both DevDax mappings */
+	base = mmap_reserve(total, self->dax_align, 0);
+
+	/* First DevDax (reserved GUP-pinned) */
+	p = mmap(base, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base);
+
+	/* /dev/mem (VM_PFNMAP) between the two DevDax chunks */
+	p = mmap(base + self->dax_size, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base + self->dax_size);
+
+	/* Anonymous padding to align the second DevDax mapping to dax_align */
+	if (pad) {
+		p = mmap(base + self->dax_size + pg, pad,
+			 PROT_READ | PROT_WRITE,
+			 MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED, -1, 0);
+		ASSERT_EQ(p, base + self->dax_size + pg);
+	}
+
+	/* Second DevDax (reserved GUP-pinned) */
+	p = mmap(base + self->dax_size + self->dax_align, self->dax_size,
+		 PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base + self->dax_size + self->dax_align);
+
+	run_devdax_map_unmap(_metadata, self, base, total,
+			     2 * self->dax_size + pad);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devmem_coalesce_then_devdax)
+{
+	const u64 pg = getpagesize();
+	const u64 total = 2 * pg + self->dax_size;
+	const u64 va_off = (self->dax_align - (2 * pg) % self->dax_align) %
+			   self->dax_align;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	/* Reserve VA range so base + 2*pg is aligned for DevDax */
+	base = mmap_reserve(total, self->dax_align, va_off);
+
+	/*
+	 * Map two /dev/mem pages in reverse physical order so they are
+	 * physically discontiguous and force two vfio_pin_pages_remote()
+	 * calls, exercising adjacent PFNMAP range coalescing.
+	 */
+	/* First /dev/mem page (VM_PFNMAP, higher PFN) */
+	p = mmap(base, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd,
+		 self->devmem_offset + pg);
+	ASSERT_EQ(p, base);
+
+	/* Second /dev/mem page (VM_PFNMAP, lower PFN) */
+	p = mmap(base + pg, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base + pg);
+
+	/* DevDax (reserved GUP-pinned) following the coalesced PFNMAP range */
+	p = mmap(base + 2 * pg, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base + 2 * pg);
+
+	run_devdax_map_unmap(_metadata, self, base, total, self->dax_size);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+TEST_F(vfio_dma_mapping_devdax_test, devmem_devdax_devmem)
+{
+	const u64 pg = getpagesize();
+	const u64 total = 2 * pg + self->dax_size;
+	const u64 va_off = (self->dax_align - pg) % self->dax_align;
+	char *base;
+	void *p;
+
+	if (!setup_devmem(_metadata, self))
+		return;
+
+	/* Reserve VA range so base + pg is aligned for DevDax */
+	base = mmap_reserve(total, self->dax_align, va_off);
+
+	/* First /dev/mem (VM_PFNMAP) at start */
+	p = mmap(base, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd, self->devmem_offset);
+	ASSERT_EQ(p, base);
+
+	/* DevDax (reserved GUP-pinned) in the middle */
+	p = mmap(base + pg, self->dax_size, PROT_READ | PROT_WRITE,
+		 MAP_SYNC | MAP_SHARED_VALIDATE | MAP_FIXED, self->dax_fd, 0);
+	ASSERT_EQ(p, base + pg);
+
+	/* Second /dev/mem (VM_PFNMAP) at end, separate from the first */
+	p = mmap(base + pg + self->dax_size, pg, PROT_READ | PROT_WRITE,
+		 MAP_SHARED | MAP_FIXED, self->devmem_fd,
+		 self->devmem_offset + pg);
+	ASSERT_EQ(p, base + pg + self->dax_size);
+
+	run_devdax_map_unmap(_metadata, self, base, total, self->dax_size);
+
+	ASSERT_EQ(munmap(base, total), 0);
+}
+
+int main(int argc, char *argv[])
+{
+	device_bdf = vfio_selftests_get_bdf(&argc, argv);
+	return test_harness_run(argc, argv);
+}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

