Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985323;
	b=RUiOrwu1oR/Htp0JDeFcFOg13LIRUW20x8ZpXMSk5FGpt6vBrUxn/6mTkEKkYPMyF4tf
	 yT42A52ofsYbQ/o8ESuWUSGbPd2mdtiEWytybgkNmMRSCPG/vJFU8tq9h3Tdm044MWmzR
	 Bq2yRO6L1O/IZpdLbmFHnPM1UyfhEcY94ipdNMyEDpzORO/rCMj1dtxfVeLL2tL4rKpjI
	 13PKQaeabvkeiCiMkPiAfRGr/khuHlXhhHbquP19ilP7IaOp9JoJgfo4W3VtmkAkkskZa
	 PTcjRmiK5uChQ2YSGrLSjhU/Y7omK5KEFhMiKWsiaI7EXrL/Cc56jirF/3MpRZEtUHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
	b=F/mINcElLmeMrOFv/C99J3OnS8qEFbF1IOtGCippCumMdcnvWN6GFsk10UouE2bDOdxX
	 BWGV/vvrXFG54n8ynI/Ml18hZj2wirzB1NMZtG0EWkoL3LNCjhxfDSW3PTqMQw8fulMjk
	 SNLUxuuBM9DeZefsn+PMnveIAS/N/yiAoma/zLYF5ibRelbxG5fTvZLPaWRHReTPgC45A
	 DaDymxW6KPFciFGYrZ48q+iPDFeihUE6fzzZfrq3bXBCTlbkbTIQEkzMAG+qBwEl8eFth
	 8jnbOf/Q2Xf2dGOVWNcDFOvQEqRQRWt7MAdvGyN1iLw3xnDRbT9JJNv7+ZnVAd/M5bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GsNLaZEd;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA27606A68C
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 00:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA27606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GsNLaZEd
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1678111c88.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 16:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985322; x=1798590122; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
        b=GsNLaZEdTfArRXO7oF2RpramqA2ECCqoH86F6eCOKeBdni56UogI3dwKIPiT1npIOw
         xDIao8SGgoKmjCEJcYCFxtj3OToMa66f8dVw9tc9Yjg8Rgrvk5zvjXTt19AZusr3mteO
         BlzMVgesLvV1WNehwSjHBMZBIn6C9MGL2aS6LvEHY7HAHKMDWw9uY2ZrEeMqzsItJyYh
         0Du8P+0hhPLMutJbzbF/58PdR+bpbZ06KwYJPSPs8wuxSoQ8wma2RWrdinhnrmPAWait
         4a8tXOyU4u/ED7qsep+n4rpk4nfVt0mvG8AmLbBgeiBohoxUXTVGMtk0mKHT7TXWwi3w
         +PUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985322; x=1798590122;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU4fCHgReFQ607zuoWHMI++lqOI5/5uPrZyKLC5SaxY=;
        b=ILzjObmA6DO48kWGNK2yAzFT5u7sIVznpwnxBTQnfdPTwyXYBYSN32ubUEA/VahueL
         5XD1W+PMtJj4WD0BR5Pp2ozdNQvHgQGkU4FAMSY+6KrjmYjV1QGLE2nTapH4hAj4WHiw
         MiSxkIp/+XxPdOT1rCXy5+i8NU7RfaSkULDe7ArtGFq5mHWZvv/D8j3MCiVlhaZ/+3+v
         vOZjXRZaYeDBUr0BTvUL9ztqBHnKGZ49+oD4C0IVRtOysNtPCji6W74Ynt3Ma5aAR8TN
         ZtO4TOdFwEx1mJZ8/TO8wohXw/+U9nDIwpwD6b2hqyvpgNuN0YQMaPzzKEtr/rMtjeK2
         OUEw==
X-Forwarded-Encrypted: i=1; AL+hErEPGGPIgD6Kt/GDadIDB7fq3QEzE9OWuGKWNvLcdoqLuPIIA0oK3UZVuRz3yW+pPtMa9m0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI0uMetWJ6iW5ie9indgPbcPD8Nk8EYQVOfeY+fq0cKSCn7582
	sLD2LLbIwEOBWXO77s1K8mVXaflQD/DtAgMgKff8M8X5LL4WZrTch/OkNeyUwjHYqyAHBLHhw57
	Ml5+a+zw24fnlq3VXgQBg/mYltA==
X-Received: from dlea13-n2.prod.google.com ([2002:a05:701b:420d:20b0:1b7:76a8:c644])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:c9d9:10b0:1b6:bd6:2e84 with SMTP id a92af1059eb24-1c9b8c2a7bdmr3488324c88.13.1797985322065;
 Tue, 22 Dec 2026 16:22:02 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:57 +0000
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
Message-ID: <20261223002159.724622-3-almasrymina@google.com>
Subject: [PATCH v5 2/4] vfio: selftests: Add sysfs_hpage_pmd_size_get()
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Add sysfs_hpage_pmd_size_get() (backed by a generic sysfs_path_get_u64()
helper in lib/sysfs.c) to read
/sys/kernel/mm/transparent_hugepage/hpage_pmd_size and return 0 or a
negative errno (e.g. -ENOENT when transparent hugepages are not
supported).

This will be used by vfio_pci_device_test to determine the runtime PMD
hugepage size.

Suggested-by: Vipin Sharma <vipinsh@google.com>
Cc: David Matlack <dmatlack@google.com>
Cc: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- New patch factoring hpage_pmd_size sysfs reading out of
  vfio_pci_device_test into lib/sysfs.c, per Vipin Sharma and David
  Matlack.

---
 .../vfio/lib/include/libvfio/sysfs.h          |  3 ++
 tools/testing/selftests/vfio/lib/sysfs.c      | 44 +++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h b/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
index 5ef515eda6868..eace9cba7794d 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/sysfs.h
@@ -2,6 +2,8 @@
 #ifndef SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H
 #define SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H
 
+#include <linux/types.h>
+
 int sysfs_sriov_totalvfs_get(const char *bdf);
 int sysfs_sriov_numvfs_get(const char *bdf);
 int __sysfs_sriov_numvfs_set(const char *bdf, int numvfs);
@@ -10,5 +12,6 @@ char *sysfs_sriov_vf_bdf_get(const char *pf_bdf, int i);
 int sysfs_iommu_group_get(const char *bdf);
 char *sysfs_driver_get(const char *bdf);
 int sysfs_kernel_warn_count_get(void);
+int sysfs_hpage_pmd_size_get(u64 *size);
 
 #endif /* SELFTESTS_VFIO_LIB_INCLUDE_LIBVFIO_SYSFS_H */
diff --git a/tools/testing/selftests/vfio/lib/sysfs.c b/tools/testing/selftests/vfio/lib/sysfs.c
index 3845d81825e35..1c5af8c78115c 100644
--- a/tools/testing/selftests/vfio/lib/sysfs.c
+++ b/tools/testing/selftests/vfio/lib/sysfs.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
 #include <fcntl.h>
 #include <libgen.h>
 #include <unistd.h>
@@ -53,6 +54,33 @@ static int sysfs_path_get_int(const char *path)
 	return ret;
 }
 
+static int sysfs_path_get_u64(const char *path, u64 *val)
+{
+	unsigned long long parsed;
+	char buf[32];
+	ssize_t len;
+	char *end;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -errno;
+
+	len = read(fd, buf, sizeof(buf) - 1);
+	VFIO_ASSERT_GT(len, 0);
+	buf[len] = '\0';
+	VFIO_ASSERT_EQ(close(fd), 0);
+
+	errno = 0;
+	parsed = strtoull(buf, &end, 0);
+	VFIO_ASSERT_TRUE(!errno && buf[0] != '-' && end != buf &&
+			 (*end == '\0' || *end == '\n'),
+			 "sysfs path \"%s\" is not a u64: \"%s\"\n", path, buf);
+
+	*val = parsed;
+	return 0;
+}
+
 static int sysfs_val_get_int(const char *component, const char *name,
 			     const char *file)
 {
@@ -190,3 +218,19 @@ int sysfs_kernel_warn_count_get(void)
 {
 	return sysfs_path_get_int("/sys/kernel/warn_count");
 }
+
+/**
+ * sysfs_hpage_pmd_size_get() - Get the transparent hugepage PMD size
+ * @size: Output pointer populated with the PMD hugepage size in bytes.
+ *
+ * Read /sys/kernel/mm/transparent_hugepage/hpage_pmd_size.
+ *
+ * Return: 0 on success, or a negative errno on failure (e.g. -ENOENT if
+ * transparent hugepages are not supported).
+ */
+int sysfs_hpage_pmd_size_get(u64 *size)
+{
+	const char *path = "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size";
+
+	return sysfs_path_get_u64(path, size);
+}
-- 
2.98.0.rc2.307.g244b56dba8-goog

