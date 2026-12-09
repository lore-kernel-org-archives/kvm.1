Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847402;
	b=ZaQBUD+0zGPiVNOaT6YDdsLSwDQm9/VEv4+BiHpmlrUqAdSwWXGfhPztIxRjYj8coP5Y
	 eXGrwuKOJSKDFFTVzu1LXUqAMxzFtAGtqhfo7K25Z665/G5VpW73QsdqHQzTPKuPXpOkJ
	 IJpukbAlTT7VmGQVIAGtOL0+t/cW1Y6BlqzN3J+NRHrU298MIKPRbJbTAvqXMUip5BxPk
	 yL9AcBr62eZ+sA7ibRbce9kSAaO5C9fq7PQ1ZwZShzn7mO7IV8s6eW/L8hagSK/hR6LDB
	 gsTBuEQZ8rzItHhmxGufY6WRiCyEhN5vxbMj78J7J9FsZDDk5zJckyKcpRZgGSWoQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
	b=GvYxgm39Us1wGE5Kf4WLwN2AtUJLYsHFVfHGEULLzKog6NyFMqxxD4hOMU8QAjcoJ0vQ
	 BEX46cgsgak6m0/FQMIBSp96SrpWi2bElUX7QpIruRqSomNPBJ/JeDyv7tfypqf2BDHff
	 32fo0sFVk0KExwRN671faDDuxnBEUBPZuOjm4Xo3fRr6e+iq5Y6qOxE6w08r3fpXEWj36
	 ++iPZyf2rdc7AkFWEvWKTiMIn4/mzT+kseITm1u17SVNCMLVpdiLv+hmXJVak+rgukW3K
	 Ra9Pr98BE4+fzq488jmbfsUzIg2QeONSSstVEoIQWQfc4a1xPw2Bqjk0Fkvkx+YYinQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LXQXCcYU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3BC606A329
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LXQXCcYU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so9323925ad.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847402; x=1797452202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
        b=LXQXCcYUIPsyt7Oyp2Xscl7rR9kENcr2vj5JrAFTFyKzbbVaIVurWY6KqpxCZ/N6uX
         dANIaNJrZCVcIZlMYyz8yGdrSXQe0v0Bl32Nj0ig9/HSDb+thsrcLOTxCeJ0O0JctpNz
         OBg3+olhGQOzgGVpeAsljWI5jVX8Ya+LJYzZGEFZ4UNS83TZiP5QbRX6UXxSExAjr/hW
         AG1rn3+svAyQ9caW3kwZjYgme2r7qcBv7SM+/abtXu1PtwKSSGrQ3nMM//hB8gRJbO+x
         bMSj9mqWxd0TEQZSf+IE2G1MxqMq9nrTd/ADHmdIsyjGKdq2+Q+LFUED2a2x2nLrLsYc
         BarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847402; x=1797452202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
        b=iiss2LQdXXtZrv0RxcOI4v3Q0z2Yj5DyDgJLNiI7eHHEH0rCO/GJ0CdXuj/5AeXEOx
         KkN4GCmfggK318KZAZCS51MJZP9B8e0zuUqBchGNC7RzO2WqzTUGHLx44FYIU4VB4A16
         mN4lAJKdBXMYMwNg0PiCPF7whafpWyIv19YLhf5FcLzwpWsvWuk/HgIz6ONlLADNtVqL
         PvYhZJDfrNK5P/uluQNgvu48cMGawu/AgIAN7ZKpdyUxLFM0vhE1CxSgVeo4dUlbG+WC
         iWSUFB1v2aiOHJIFFwm06XbGOME9OgwabuSkB99+7zmNehYLSoBps+rUOfRiDyxukaHi
         LQ6Q==
X-Forwarded-Encrypted: i=1; AL+hErF+gxkSmNe4qoGRYwHS7mUhpUGM3q6c7380SlN0cv+lI6pu0vvOWPNsNwKWio9TtrHKbg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/oiX8xkOmH8wvNGqFlzLN/ZKPLVBv+eTHZzVUuswo9vHmYLH5
	lExkhisvcyVA6XNd2AceLy35PwhilM7K1bs/+/gqALAbqp7TrV7UsNTi4VMb3PaaIiA=
X-Gm-Gg: AZFdTZc4SpK+2w7w31N778hCq1nPLUQUqO5kI0VE2ZnIDvJQd35xYxkPXRUR8SxSZP4
	rYk2mHwXrSz/3PRUyLo3i4hmeGlhVu1M2oopsvWOOkGYmgILZDSHAKSp0CG2aw46D7WTcaBRZd+
	FG4JpA+3fG0qpxPrLzdqUkGXr9C3mO1DGV/a4+eRu7tZNzMe4WSjRjwXJ0Cf9KC98nijRNUHx33
	6IU5K9SnykuQ1lX/8c+m/0NsW4LoqmJTwVuMEwWdOxHWysNxgFOducb7xPIsKz9qmWtmZVHlZwz
	zixzTKgGpSLMUAhCvmPDlr1ZPK04oOsdnrmfFZnKlwDH2tfrFwE6Dtfq0GMlcYq87SfVYOrEKDo
	fJ/BEvUYcKP/e+0Zh+UqZEsU7bL3Y4P8GFpslZNByDSthmH0AmVHJwAejRUgBTXngdfO9Mcglei
	9ELD2VhNInbKemWv2ZYATM8C1s7p3mplrAVU1UH0XehfmyRJgKfulMr/561hT0sG+TEMqOi+CPc
	yb46d1tNl31DPa2c0aKDOU59HTZroDX0bTB9O67jZ6d33JmfGDTei26PQ9lYF5xvdg5YK9furKI
	JiskhqXSLPYuppQmXyHe2IWmEB0qHWh2GZ/i26Vi6qSoK9/QATIZ5RE=
X-Received: by 2002:a17:902:d50f:b0:2ed:ef1:f78 with SMTP id d9443c01a7336-2f42c3f6ef3mr39049615ad.21.1796847401594;
        Wed, 09 Dec 2026 12:16:41 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:41 -0800 (PST)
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
Subject: [PATCH v7 08/24] target/arm/kvm: Add support for PSCI 0.2 to 'features' flag
Date: Wed,  9 Dec 2026 14:16:11 -0600
Message-ID: <20261209201627.358877-9-mathieu.poirier@linaro.org>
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

From: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>

Starting with kernel 7.4, hosts initialing a confidential VM are
required to support the KVM_CAP_ARM_PSCI_0_2 extension.

Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index dc1004785cb0..80296e0a867c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -390,6 +390,14 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
         features |= 1ULL << ARM_FEATURE_PMU;
     }
 
+    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PSCI_0_2)) {
+        /*
+         * Versions >= v0.2 are backward compatible with v0.2
+         * omit the feature flag for v0.1 .
+         */
+        init.features[0] |= 1 << KVM_ARM_VCPU_PSCI_0_2;
+    }
+
     if (!kvm_arm_create_scratch_host_vcpu(fdarray, &init, errp)) {
         return;
     }
-- 
2.53.0

