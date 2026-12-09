Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847425;
	b=gvqUVlFnzChqyckHQfTlX3zfGpUNgpoaQY4fJ9FV2Z4EFSfj63bEOc4MA8eRF9hjdGj1
	 YEp3ruvl7fmYv6Iy2cb4RXMuG9+cuUUokQcOTe2iHOLtnm3D7CtUmJYLuGS1QK74S7tKB
	 cMxDIWoI9aatlojtnTcGfmpXDzbtwgUWG4qAh1eCmPeQIciObzLf0xzsYb7UGS/baE2wH
	 sD5I3vcxlEB5IeyZZvClfbWV8Qk25t+0XHC7K2Wyvdps5cLj1/L7mhk8/6TQMmKAYGcBM
	 t/E7QXo9jp+QliqPyAxtnR0OTyRgmgTiQHTUERTLjf7lqIZoNWimMiIMNkPdzNRNpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
	b=19a99rIVD/GV6ZpXZrt9mUDsEyFs6p2A2lilSpKBc9aI0aOdXszJdvB38CFfndlkoM5D
	 xbL+JH3j+m5NbO5ei/quFBKp8IYAOCgvcITPhX4LQjEQz7iDBB9itqlEHwVwrI057MjxW
	 /P26+NK+OB8f5ibT7eTt7l9V+/GgmcZKoDqXuRixIbrgeXL5EK3g6LxU63QEVP2e3iTMu
	 7v0G1JOsGwM599JhEcAPg4qbTgwKp2xBRVcogRxeSsah+qVmZSzYkWUXAmW9Y3GuDjuuc
	 WwRem+zPxtF36azwHgV6lNWyNXumbHmmCYCi0DukizR6nPiU3a/fYr+7R7Ln4fZxFIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mi42EhM6;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2A6606A327
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2A6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mi42EhM6
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso8951775ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847423; x=1797452223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
        b=Mi42EhM69MPEggfEt9HcXVWKnJcxtaFMcbG5NqWsuffmQzpGfHdTE2YOFtGwNvIh7Y
         fU/Q8eB10+oJof39TVyGidXSJDKFD7Kh5f2nXjJPEqh2IK0rYVyq5C/SNm8tNNn5uwbD
         Jzm8nA1dXl6mobx7e2MqHGctgVVnKMTzOGsiaFY2ePMYDyjxSxu6a8QG6vpnsJ3s3z23
         YyI3pBY/sgRdGs5k1dSmoQC4x3+w2Qu9qzMKLAiaF4DLM6I8b94SEMuwKAXDLAu6c+tb
         JfC+5JwuSWkMnublok+Mg9SA7bUIL4DSlnpd1qinLUneArNb/yEvbv4jMsp7inUFmYoI
         uhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847423; x=1797452223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
        b=B/mlPOMwxBcxd7mOFTaHqRYPq+yrRGXanL1OceJxL+AA4G2+DEqUUVPPHbtCKAIFV5
         8aeS7e6Beu/SnU7TpQXhmUXKSpLT1iLJ30LYAWrDOjpYAuuvHjabG3nKCpyimQgSSITH
         paiqKdaLYyuDVs6XZ7YZ3ncKQwFEDVxij2wKw1RTDuJkq9Q/LywOO2GD06tX9pCwqCa9
         BtwMiOf2FEt/tfl/9YWWkuFEZH4nQIX5Kk9QLu6r220NruDUNz+J+eJ7wINVgE6uE2kU
         XwreXVyBu/K2gPZu3ajhoDaaaEqVQs+TBgSEyBx0tq/ReBuA7xV94zxWraJiLkrn6/dF
         KrSw==
X-Forwarded-Encrypted: i=1; AL+hErH1ycs6bO3ZxtgQK9xblFgTPanT20vMcpgbPxJDQ/e0VYUXPxcEqAv2LdMqU6ONgDeD7d0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK9TR49YEdBT/TXPj/EtYwZeOeAkB2vO/bHG/TezIDeUjNcIUG
	vCoUvGIpB2oURSa7j7I/rP1KwUfYMLQM32WcitEE1rIqCinsCYmyKFUpCHeMKDG6jOY=
X-Gm-Gg: AZFdTZe3UOLwLl2Csri3K+Ou5S9HDFnlG6is1+RWrC/6jCfOmQpE8+Ds7+BgZAMNyTu
	zQNgSZkh9RLOmhnZ2fK3aJK7zX1hwD3epLKlwXRtXQyWB+55yD4jofFwUhvjKKxohSVIFTnYemv
	1q/B61GDqPtaNvisFu1NoVJAH4iX9rabs0DV2xqx0TZVCGquC8ANLi0ESIN78LvlXrfObqvN9Wf
	/PARKdBx9M8XGVq9GwDlqYGuUWtSsFibsRRKJ3gblTNoAb+zCcTjdhIfmClLe0FWkgouaNYnlTy
	+k/QCZQXaHQuej7GE3T+lOPvmAZ4VTQAd6ppQYnEH0zRYNRGuaq7m1XxMnjDwZDT2ob/D05PWLa
	UkoV+QHPy0TgtmwiV2So1a4TpsTC8S/tiHR5cXU9nbXW1rBj4pNRNxKFmfQbki8bzko+CpHq1DH
	UuCi1J6X0YboX9/hHrDcqG/2IYCPPuLxoF23CYqaLl/Bm4JkT+oEOAtDhxILMULtQ9IbcA/oqXn
	fs8kXcaqDTkwYY2h541qviBWQcW79HCPWJ5g7eFatW5mxG26Li4juojJhP/sOM1ybisFGjBlmHR
	Obf/ajqXeC9bTSWrdU0cs9pC38UNLdWuE3X5i+Y2VREf5eRSK2z5GEU=
X-Received: by 2002:a17:902:ccd2:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f42c572e5emr36219665ad.54.1796847423428;
        Wed, 09 Dec 2026 12:17:03 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:17:03 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com,
	kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	peter.maydell@linaro.org,
	mst@redhat.com,
	cohuck@redhat.com,
	pbonzini@redhat.com,
	eblake@redhat.com,
	armbru@redhat.com,
	enju.kohei@fujitsu.com,
	lorenzo.pieralisi@linaro.org,
	gshan@redhat.com,
	michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 23/24] hw/arm/boot: Load DTB as is for confidential VMs
Date: Wed,  9 Dec 2026 14:16:26 -0600
Message-ID: <20261209201627.358877-24-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Load DTB without modifications when provided.  That way it is possible
for a verification entity to reconstruct the Realm's initial measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 1e8efada209f..9b3d3558bcbc 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -477,7 +477,14 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_info *binfo,
     g_autoptr(MemoryDeviceInfoList) md_list = NULL;
     Error *err = NULL;
 
-    if (binfo->dtb_filename) {
+    if (binfo->dtb_filename && binfo->confidential) {
+        /*
+         * If the user is providing a DTB for a confidential VM, it is already
+         * tailored to this configuration and measured. Load it as is, without
+         * any modification.
+         */
+        return rom_add_file_fixed_as(binfo->dtb_filename, addr, -1, as);
+    } else if (binfo->dtb_filename) {
         char *filename;
         filename = qemu_find_file(QEMU_FILE_TYPE_DTB, binfo->dtb_filename);
         if (!filename) {
-- 
2.53.0

