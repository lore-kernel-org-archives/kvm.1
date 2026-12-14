Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211023;
	b=GZdC6+ITzcIvtE61YIySlpaWMNT4TwMI8M96eBueA94E+o4aPH6fTv85agzESIPiJfvT
	 i3vNfmCWPQExazj1GI6hKcNAiXrjTbvFVUiDolDF3jslGimdUjY+SdmjanhKJ1j5H4vn+
	 o2mfu2R7dh+oYOiwCEXi+3HE940enxXSSKq+wTJ6iFwBkDhsh2na10Uf2H8jQQvPPAl6V
	 xbuT8oirpjbFSMji1hQ9hqkbgTlAwn8ALMvlWFAkw4chsg4Wf8+SxKyd1PIEcE24EFlx5
	 NPL3BrKcrAclwJPhBplYubdn+z/E+lP/takJeU7V9x7Md4qJHOmjhKkhVDhzsKT3Xtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
	b=nNq1FvE9gFJraqHPs8zJDpOtVYPXxkC0Wrk2hy8vY7WDiH1QdHTeIK+/nCW6p8fiNfG6
	 kCd8NpMa60mTaozc4qccHNIbF/MYzsoZHVKxC/ppv1BpzP8YhF1uo/g8ZvnY4lPHkxQJZ
	 omu+vt3J9gYET8gqtV+aD0wA0WXT6a1aHx0xhVmwHWdSRkq+2AnuVVQwfzgIhf18+G9n0
	 HMNUkM3jnWwc/bvS2h2hM9kH1wjc79QDzqBy+1XqlkfIPuK61CjqsV80+CdznDltzL9os
	 g+hgWuo7rpgiGOx2R3kl/vTilwEKQU9gp5Ga012raceAoRdXhB8juJaS4oAVAL3IqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M5gThsH0;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D99560A6F4E
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 01:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D99560A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M5gThsH0
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7150e6da54bso3315184eaf.1
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 17:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211022; x=1797815822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
        b=M5gThsH0hlyhZ55RpYep9flax/KU1GGoFrM8RK0gzO8QIvxhK1UH5c+wq2RxB8lhsE
         ovosK1NdM6rsbmo61LwNSY80hQRK12C/iEGRmVmRPC4940P3c45uqePcAqUXGxSJSbCc
         0xy+ZOdSDOjW5QEyPAF1PAXaeLz2+W6cPeUlefgahntGeydCeht8YG5Bx8Pgf4EiGPfm
         u99SldZRA0e0QW683jPhYhMT2nymOHDXEElzhyYx3jjwHD26kNa7NJhW6xv9EIhFj4tV
         MyAzlBwq+Ar9EHvS5d3e0INreiMopK152tqDyJ5TRltXnqbIy5blatoUDRe7u5h02V/d
         EKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211022; x=1797815822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SO+gD34VARONb62smUJB+Vzq0OQMyq+4TdGOzEGPmHU=;
        b=eTb9ic3kNlKG4upYqHjnEMU7SQ4IDuW2vdfD/KffNiqs9jEJZpmnrzHIPY17jQpovA
         J6nL0p2DMNCPjAxwKzkFucmc9UOPYSRbUyuXI8hr6CMCuZRjau+K6Vdm7ZTdZVsts4X5
         gdB8k3nA1SYpbmVnePbDUSyOkewlXWckBkQ6YRU7GhGDFua39dB+pUYQsBAQS3INBgtf
         a2p+N1fLDUh0o3GL3LyMMigqfG0t4KRQFNPD6FnUJmh63AXlJcUnR65pj8zOD2z+Zlz2
         DTTC6/NUA9clmvcm0hKIxCzF/yz1vYJjzx0HyWv1/QmpUVL4iJyWOs8zNmYZNrgB3Dke
         r7eg==
X-Forwarded-Encrypted: i=1; AL+hErFLu0mBbPh86GSQnPrTypJ7Jp2Qa9fIkK6y62P4GR5Hucxbe0EgHiGe1dazEUlRdoc3Vis=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Lb3CPDTPrySmPBPr8gs9+9/tFSyeLqnYZwBDxQ4thXNyAee5+
	4LrFogjQhD+5unsmaFEpuMqxPOa+kt6jyISmZ/5aQNd13wxZDxzfvnoTSkHUmAVI8BDW6r5MfT5
	iu00X71Obep9MUw==
X-Received: from iliy3.prod.google.com ([2002:a05:6e02:1183:b0:520:6d86:da98])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:179a:b0:717:da:ba3e with SMTP id 006d021491bc7-71c62362abamr5029672eaf.19.1797211021918;
 Sun, 13 Dec 2026 17:17:01 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:39 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-10-skhawaja@google.com>
Subject: [PATCH v9 09/18] iommu: Add APIs to get iommu and device restored state
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pranjal Shrivastava <praan@google.com>, 
	Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
	Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

The restored state of the device, domain and IOMMU needs to be fetched
during boot in the next kernel. Add APIs that can be used to fetch the
restored state of a device, domain and IOMMU.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/liveupdate.c       | 70 +++++++++++++++++++++++++++++++
 include/linux/iommu-liveupdate.h | 72 ++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+)

diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
index 07edd32dfaf3..22a42f5abe96 100644
--- a/drivers/iommu/liveupdate.c
+++ b/drivers/iommu/liveupdate.c
@@ -313,6 +313,76 @@ static int iommu_liveupdate_flb_get_incoming(struct iommu_flb_obj **flb_objp)
 	return 0;
 }
 
+/**
+ * iommu_for_each_restored_device() - Iterate on restored devices
+ * @fn: Iterator function to call for each restored device
+ * @arg: Argument to pass to iterator function
+ *
+ * Return: 0 on success, or an error.
+ */
+int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
+				   void *arg)
+{
+	struct iommu_device_ser *device_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+	int ret;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return ret;
+
+	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
+		ret = fn(device_ser, arg);
+		if (ret)
+			break;
+	}
+
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return ret;
+}
+EXPORT_SYMBOL_GPL(iommu_for_each_restored_device);
+
+/**
+ * iommu_get_restored_state() - Get restored state of an IOMMU HW
+ * @token: Token used to preserve this IOMMU HW
+ * @type: IOMMU type in preserved state
+ *
+ * Gets the preserved state of an IOMMU HW using token and the IOMMU type, and
+ * marks it as restored.
+ *
+ * Return: struct iommu_hw_ser on success, NULL if no preserved state found.
+ */
+struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
+{
+	struct iommu_hw_ser *iommu_ser;
+	struct iommu_flb_obj *flb_obj;
+	struct kho_block_set_it it;
+	int ret;
+
+	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
+	if (ret)
+		return NULL;
+
+	mutex_lock(&flb_obj->lock);
+	iommu_ser_set_for_each(&flb_obj->iommu_set, it, iommu_ser) {
+		if (iommu_ser->token == token && iommu_ser->type == type) {
+			iommu_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
+			break;
+		}
+	}
+	mutex_unlock(&flb_obj->lock);
+
+	/*
+	 * The incoming FLB data is only freed when the live update session
+	 * finishes, and iommufd does not allow its preserved files to finish,
+	 * so the returned state stays valid after the reference is dropped.
+	 */
+	liveupdate_flb_put_incoming(&iommu_flb);
+	return iommu_ser;
+}
+EXPORT_SYMBOL_GPL(iommu_get_restored_state);
+
 /*
  * The driver of every preserved IOMMU must restore its state. The IOMMU
  * drivers are initialized before the late initcalls, so preserved IOMMU state
diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
index 55af22d6c218..e79c92245e9c 100644
--- a/include/linux/iommu-liveupdate.h
+++ b/include/linux/iommu-liveupdate.h
@@ -13,6 +13,16 @@
 #include <linux/liveupdate.h>
 #include <linux/kho/abi/iommu.h>
 
+/**
+ * typedef iommu_restored_device_iter_fn - Callback for iterating restored devices
+ * @ser: Pointer to serialized device state
+ * @arg: User-defined context argument
+ *
+ * Return: 0 to continue iteration, or a negative error code to abort.
+ */
+typedef int (*iommu_restored_device_iter_fn)(struct iommu_device_ser *ser,
+					     void *arg);
+
 #ifdef CONFIG_IOMMU_LIVEUPDATE
 int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
 void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
@@ -37,6 +47,47 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
 	return NULL;
 }
 
+/**
+ * iommu_domain_restored_state() - Get restored state of an IOMMU domain
+ * @domain: Pointer to struct iommu_domain to get restored state of.
+ *
+ * Return: Pointer to restored state on success, NULL on error.
+ */
+static inline struct iommu_domain_ser *
+iommu_domain_restored_state(struct iommu_domain *domain)
+{
+	struct iommu_domain_ser *ser;
+
+	ser = READ_ONCE(domain->domain_ser);
+	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
+		return ser;
+
+	return NULL;
+}
+
+/**
+ * dev_iommu_restored_state() - Get restored state of a device
+ * @dev: Target device
+ *
+ * Return: Restored state pointer or NULL.
+ */
+static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
+{
+	struct iommu_device_ser *ser;
+
+	if (!dev->iommu)
+		return NULL;
+
+	ser = READ_ONCE(dev->iommu->device_ser);
+	if (ser && (READ_ONCE(ser->hdr.flags) & IOMMU_SER_FLAG_INCOMING))
+		return ser;
+
+	return NULL;
+}
+
+int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
+				   void *arg);
+struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type);
 int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
 void iommu_unpreserve_domain(struct iommu_domain *domain);
 int iommu_preserve_device(struct iommu_domain *domain,
@@ -68,6 +119,27 @@ static inline struct iommu_device_ser *dev_iommu_preserved_state(struct device *
 	return NULL;
 }
 
+static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *dev)
+{
+	return NULL;
+}
+
+static inline struct iommu_domain_ser *
+iommu_domain_restored_state(struct iommu_domain *domain)
+{
+	return NULL;
+}
+
+static inline int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn, void *arg)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
+{
+	return NULL;
+}
+
 static inline int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser)
 {
 	return -EOPNOTSUPP;
-- 
2.56.1.987.g2ec0ab4260-goog

