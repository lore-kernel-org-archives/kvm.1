Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543482;
	b=DWJix5RmX0/rcAhy8Lhyb+4UPrPTVp74dhvgDyXMhZSdblrQEMgK45GGbXLbc0eiuLsA
	 XiBi6MNMiPxlyHZpI4QsEGY4lgglmlcU9fr4jEs/J04w4gOmyCOpC7yq3g87BRjvqIkaP
	 p8eDej//Os3xZDrmnzD3Og8IzmnQSDdpUQz6Eo32/HSsooZjTo0zX0NtLX6+7VjU1IQ0G
	 gHE8VuLqjl6O28zM7weUYbYU+sE3u7o1aLX8KL2vwRximtvjVZwpf2kh1Pltk21xlGVI9
	 laH0YL4VgN7bDdVSVdNoQJnQq+CneKrTC6arWnIikKVaqTLNg/mBYtFVLL4bq+90WVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
	b=d6PtG8do4JwCOmjD/bseZDa8NDuJ8hoBGDbx8Qh5ons0gCDcFPgS/gK2ErPQrDi9lQI4
	 rCrb213xvkkTmmhW6aDsdk3d1jzPkcBkmFr5LRT2w7sV7uGVVPoaUp6t1kBN/TCHsikOG
	 60bHtexjwgrbhSR+ztXmWPHDOOBTpw4ef5N4832jTUNHFqgSOXTJGvzlkiXAOHTCHnYnF
	 P+Emha8xFAHo3iqDzOEtEt0tYXV6gWsiRj3ERS+04oCfMtDABuGdctsJsOW9lK161eI8b
	 BzDk4dTG3t5Jy4RCaCf6PhPKlfpCuO0PM/MYY4EclU7dgrybF3i+NIci3hAKxA6qh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MUY1O6rl;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0B0606A331
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0B0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MUY1O6rl
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e647b688a3so969547b3a.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543481; x=1798148281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
        b=MUY1O6rlB3/Wr+7nI9onzJkclFM8zZ5iDweUmygtRYFrJCoMqzVpPnr6Up88PJFthR
         GKFmp1EEq0zlj9MWtXUZXKEEsjUf++oGv3vNuHD40hZcgKOsmMtrtI7hbVG6ei5sfNvI
         n98qhGaIlgctATH2mgKIQCkGkPQxGdque8rSxl+VBGi1tb4Aydz7ucd//8gZ1EUIiJim
         ZjByyNT9DjKgDFN70pZfSgKW8dz+F0CiRXauZeffYGQxGbU019GduUQwsSZxseq6E5Rn
         sXBH9D3A9zPpBl6+iCZNunHoQY7yqPhwgQupYhB0g9uzk8gyKYWlbvFw15LSoMi5GxGo
         An1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543481; x=1798148281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
        b=zBVBY3NI5jcl3NLuOMgla+iJJhGG70zxcJuxrIZR6K1M5W3dHqrUhnEZUaH86wGhmQ
         BJhbSaPYKI6Wr6Xt7Pf9kRJY21bhY62LGP0xjC76hezQt7xnUBj7aKZLFWVVKE+4/mu4
         A0AWqzCublWFnXBAhCucgqMoASDOqOjcSxIM1mhHbKKS8akSwz+5Dgn1J26bZPrV90Rh
         QOguHp7wHIlkRuEwMeN8uMUNqZlLxC49FF5KvPgFCtGe4EpW7eRBxi6QelcWnsn7n6jg
         0OnQ1wTKh090YNX+Yke/bGTFGIMyyOOzGSNkvUIlPPobJYJDZ9EFIiWveYbJ1ID9I50x
         YZcg==
X-Forwarded-Encrypted: i=1; AL+hErFW9M16xuC8Vy8Y+g3KJYb+vVIfAJ9ADypbCbS1sEy7BtftTWXiEa2p569nFp3S8hw3jkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj925TqrIXr6Xo08Mhpb9ys0KmQCB+MMVtbfuKO0W4+994DHkZ
	Y9ugEHHtMcMWoE0ioYAbhMdKuvCtuJJBJ1VIevKhxELcMa7YQNT6RI1L4j/248jhXvs=
X-Gm-Gg: AZFdTZf+T+w8BctbpkEpFlVidnY3JdttnfWtayfRjVxs5BlbZdgVIXAnlrm+MDx//R0
	C5mi9c94DqFY4CdFnXRymvfUyt3WSXUwitEHqh0lVI396xcE539aOldAOX+hD58WT1chCGrGV4Z
	9IL6ItOJ8jOy+jFadPNpbT7BNEklCrN4svwyzrc+JcemnbyaN5azxwKdepDbRM1JLwtjwGCmdeg
	PFX5JvibmSr5wDUVnR0aWNJENGT5n54ByjrgbXv+U+JxAZMfR5O1xTpWy6gSH3dgRg8WrsVmFyX
	g92Y9Pi/JF90vpXDBF+KjUaUjPdJwukEnzDmFyrPD8+sn8YxuRx+5Hzzus0Cpb8MXPClyhkRYVs
	YljnuMEo2NzNGJDggCwk7+LBd0BJzjWFF1Wa0m3wUGhFinWjbg3m7RywvIccbo0xR4IkBZh5Bo0
	GH81j6ZYuUpWc31VHH26oqih2q8+Nte4Q1HLe8xh1k6DAiHhLsbmL72lYbbBC2yqmlfxjXAl4ab
	fA3gkJ+saAwUbqtVfFR3MbQWCcRL5J69zVHGSV43LihxRE7MSRK1Jx6MEHDhlewXKJf5iKZA1lc
	jzOaSL3vFaAreeXYhQfB7EvRdFM0YvWeIze5FtOjMfHckYpkGBaPA2E6bmBkK2Kb2bC3yXzrt/2
	9
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b9700071a7mr1563323a91.8.1797543480940;
        Thu, 17 Dec 2026 13:38:00 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:00 -0800 (PST)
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
Subject: [PATCH v8 01/24] [NOT-FOR-MERGE] linux-headers: Add RME related definitions
Date: Thu, 17 Dec 2026 15:37:34 -0600
Message-ID: <20261217213757.2945959-2-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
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

This is a temporary patch intended for testing purposes only. It provides
definitions related to supporting Realms by the QEMU-VMM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 linux-headers/linux/kvm.h | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/linux-headers/linux/kvm.h b/linux-headers/linux/kvm.h
index 7850bd464222..686c199e2558 100644
--- a/linux-headers/linux/kvm.h
+++ b/linux-headers/linux/kvm.h
@@ -689,14 +689,19 @@ struct kvm_enable_cap {
  * address size for the VM. Bits[7-0] are reserved for the guest
  * PA size shift (i.e, log2(PA_Size)). For backward compatibility,
  * value 0 implies the default IPA size, 40bits.
+ *
+ * Bits[30-31] are reserved for the VM type
  */
 #define KVM_VM_TYPE_ARM_IPA_SIZE_MASK	0xffULL
 #define KVM_VM_TYPE_ARM_IPA_SIZE(x)		\
 	((x) & KVM_VM_TYPE_ARM_IPA_SIZE_MASK)
 
+#define KVM_VM_TYPE_ARM_NORMAL		0
+#define KVM_VM_TYPE_ARM_REALM		(1UL << 30)
 #define KVM_VM_TYPE_ARM_PROTECTED	(1UL << 31)
 #define KVM_VM_TYPE_ARM_MASK		(KVM_VM_TYPE_ARM_IPA_SIZE_MASK | \
-					 KVM_VM_TYPE_ARM_PROTECTED)
+					 KVM_VM_TYPE_ARM_PROTECTED | \
+					 KVM_VM_TYPE_ARM_REALM)
 
 /*
  * ioctls for /dev/kvm fds:
@@ -988,6 +993,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_S390_HPAGE_2G 249
 #define KVM_CAP_PPC_COMPAT_CAPS 250
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
+#define KVM_CAP_ARM_RMI 253
 
 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
@@ -1674,4 +1680,14 @@ struct kvm_pre_fault_memory {
 	__u64 padding[5];
 };
 
+#define KVM_ARM_RMI_POPULATE	  _IOWR(KVMIO, 0xd7, struct kvm_arm_rmi_populate)
+#define KVM_ARM_RMI_POPULATE_FLAGS_MEASURE     (1 << 0)
+struct kvm_arm_rmi_populate {
+	__u64 base;
+	__u64 size;
+	__u64 source_uaddr;
+	__u32 flags;
+	__u32 reserved;
+};
+
 #endif /* __LINUX_KVM_H */
-- 
2.53.0

