Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847392;
	b=luqE49joUaeWzkZPiFk/dkgsl7oGhBblyfGFP67+EKmYMyOJ3tAcrVLz+5aohUNCyr2+
	 toIS3TQQYkJ/ZKY6jyShrittqBWAUSKUie6k5ZYRTcIvkb0pR4o3VynYjTsozLrqpFxwm
	 tcIuzFiXD8gr3gp6xL8jjVZnx02SS3IsGOedyGLcC4oc5QKQpSJaEwlUbtfZFNIo0Fs3X
	 3JAS3ij96X0ALPfSgFDqdvv4T6dg2FtvGxOUJIOlrS+tMDRn4uOccQQOzoTgLDEhLHtnX
	 GiWy9N1cLJuNZmug2GDhTl9+trclGQde1Zp2EdCMdWWMNfv+Cjy68ctGZGaelA9nlZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
	b=WScexCXgEOENYc1Fih8ZNfIxiOdQZDrFlQ0b2bIORB9GTXdegzbQuqBM510c8jMlAwk2
	 DBXMlVosJIcqdEec5u6ZpQksAN+gvYPFqeoDDbjuLuj5oqS5vcQIAIvpfbIJmRW8EKeL1
	 Biv8mzVW++BL77pcqJyu0cnHPrznhRjLsQSrMeXeCCUrzHeLGQ2dn6MmZ1FWY/WR8PZit
	 R8YusYmmmq1cyaD/UzXFElwMRbaz07d9mwDBkHdFJ9VsYf65EMmGP6GJS/cQHdRVdDEBv
	 mJEhPkWhfNOSkNJwmjo3IzYYL5L0CJng3c2diI65lW0lDAPxEgUyxL6eiHwJVpVP2wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="ToUt/yBK";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387E2606A32D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ToUt/yBK
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f045b921caso9041455ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847391; x=1797452191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
        b=ToUt/yBKYOQaswy7NhNm546h6r0CKA035reBscaMQM+01ICaqC7vPjQNWG+Tn549nk
         Q4ADvFxnIEPgf5u77g6SV5Riwl4x5ztbSZaH1G4TF3RPW9CpDUefZNE/LbEyrhLtYwa+
         5SA9WB+dyB2I6dChN7eLxSQZ1XEiS9ORbt2zh7AW1DHb9cRm9wQTQJRBNHQ9g4Ss7o9L
         IQc7kgqaTFCGWodgqKO58uW8C0/hDvXvz0+9Mha7FLdvHOlpOW4QgTtumG+U21gaIFGL
         qDIZ9/+Z09VNdFNmjKy7rMpEFr3+BE6NKD5vOLgNGrA7uS7uJP6HAuFkE41PT+Ea0wTZ
         bm+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847391; x=1797452191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
        b=qVQqLMhFgrOzu40xwS9AR9FPPXHAI4vfPUevTgexWFf+3Ox5WbhHO3npI6xeF2b2UU
         AgCqz2gctc9uJdwGxtaF03qZizv3yTTsazXvPSjV0g3AHV+pVEWo7Xgqy3d7U+6kP02h
         j9V0oh2OSVtFKIf0d+iuhVeTMkFKGVJzl8M/HJWJnFhQqeRynAUxvgH9inrqwfN4Qpxl
         CXKzUDNfws8avOzSyms2XQfi3s8oWcYBDA3qJ6T0E4uvZTiXAJJ3MigJu1jDEUux139y
         9Kd0cyUKItWyvJgZRMEpuvm+x669gDBCEr72cEGyPKAo6dme47pHzJYWSIpZOCccN44e
         2Rxw==
X-Forwarded-Encrypted: i=1; AL+hErGF6izwDd4rKdKq0BEQF8dQ8Tz5LqcCJbLL6MS9G8qjdkXcKmu7YLD0pKCigPikfSCP4nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEMWMy2lHOhazN/pz4oo4SckMJdpdSOLtlwUIN8FSQDXK7bSds
	rcdHom9mxPWEUzcXu1jALfF/hMVIjeUzbwyyuJKtQILbr4P99mMBijSZKSab8xYEFtE=
X-Gm-Gg: AZFdTZedBXkHILIyKRA+jjqby+xyBnocaiuxoemTHEnXO4eqAmR9XAlprQqT0mP9Qz8
	ygMKJwDsxK9487zGcpbTi+XZ16D3Wz75ocS2aBn2zTyqw3a29bnptDzMXtj+TFZi8lZ8TLknyIe
	6YKgwE46BbHH5CAE1KnhLo22N3lmMI34E/kmODnbpkQ6cQtj7L643hCpu3PP/Trb038QR+z1Ces
	RctWkal/xox8q6qOKZE0/fysuosyZ+jeh96pjPYM/Su6RiATnV/7A3oPQsxZnk33xI+ou11BUXQ
	RmdECpHc9OjITjeaOyEUfCfLT+YytU7xZ4WAQobPsepSmSp7q4IwAA36wgZ8IpXHe2mulATLqaD
	u8nSm3jrZ0sPLgj9wgsY4KoWaOTl2c3SgD/x3CYQjRi5VQHEWatQ6+qYiVV/ql72e8Uxp1ADXWJ
	atNrYTQoY9Ss1ll9yVfeKkc9PFidWOqE+2KiwwL985WMJ1mScAANLJgT0rNPT724piKdfFfrSJ+
	zi1e/CEPXBzEsnFRNBS44XcEYxpMEVrNsIuj4Gl4j98N7RwVor37wyMTXmf7xYxFH/Q5G/Xi1kV
	pGPhzbzNX7qQsOj6Z3niLrRc/0htieYYVNAMRsGBReFRaYY+ZQwBm6wHm8w8zn/OMSzIKe2TpGO
	k
X-Received: by 2002:a17:902:d58d:b0:2ef:f312:b842 with SMTP id d9443c01a7336-2f42c58788emr37492375ad.46.1796847391473;
        Wed, 09 Dec 2026 12:16:31 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:31 -0800 (PST)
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
Subject: [PATCH v7 01/24] [NOT-FOR-MERGE] linux-headers: Add RME related definitions
Date: Wed,  9 Dec 2026 14:16:04 -0600
Message-ID: <20261209201627.358877-2-mathieu.poirier@linaro.org>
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

