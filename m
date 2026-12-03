Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282586;
	b=laMcao8de7TxbSOhKYcWHjdj4uxKDEaOF4xFb4xRDxjnW+bZdyMoGfWY23cjuYRT+6/s
	 bzbID35AJ9+4x/vhYV2bK/0uB3WKh4HKmg1s4ONqm95z/mYPeQ4ViAZrJvNLvjERYCuIy
	 Byqs/lkSVn/GpsXQC0x4QYo2SGDVqLstMz5zT4WVHy1Tr7y8jtnQeYZliFQge5Z1wDWcn
	 PtBPhyCP4N1H6GYg9J4M8neERjftzZG5uAquYh4z+pYp0YWvx10Qiev2MoRYI4wGOfPVO
	 WH7c81e5+JxdO7E1vDK4fvA8WPKPr1jE2u2E3J9oyP3XxvGnNC1RfSHg8ccdktBST6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4Y/FGGYmdBiMKs1dseHS+wuXMrPm1jwzMLMtcfJZnRs=;
	b=HgrLB8GlV33lXPV4VdCJvMaZPX7yOjUCM31aH7I55YcfLGpYW8x3wL4A5adpLLyCPNSN
	 chydqSOhLBXIZLas/p/A9OL4rRZRYssYsIT1RUzv8WYgZ1JJqUG2MZ9A0sPEw4XbaEXtJ
	 vrdOrxXg+jHBi6Oz8JkKJ2aiHLg949zztbMwBpJewvliTyxlSXIlD9Bf0l3O4IZSN8iGb
	 UCK4yCklq4JFvwCis3E5M3ncpOGBlqn2GzDlcJxVP6tbiAtXSZehqfVKbvrk3ajGoVF+/
	 2qgf90zeEglJlRKxqw3lqJEHhCzhMmypZTyBAeldEfdRmxV+B3BiWs/uNtBxQ78GIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsLJ4858;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AFF606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 07:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AFF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsLJ4858
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-3872c47856eso504940eec.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 23:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282585; x=1796887385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Y/FGGYmdBiMKs1dseHS+wuXMrPm1jwzMLMtcfJZnRs=;
        b=KsLJ4858xiF9J1pbGfquT1TpCotQx5a17zpB08gbaX1oIO6XhLtmvqUUvT7Uy83w8G
         IsH5DFBTlhsfmxSqCXaOnCISSeLe2Yf+DJoHGnZBTHbxtwIJ7+7D4BpecoYnuN/yde+4
         dgbpNjyxMd7BDI7RFYSoIbTC6wtcmfUZPr8RzbxxHPBXSBs56VMeVmmlb7xvOVxgRk0L
         uPNh4/LTxLJGKpulnx/FwutCILihv4OQ8K20f3Jg4h/0y4jKk8rmsDeEtaXC56/uIKFU
         iCxkn9FSGraW0wg246DsVqoUF6eRAR8yssGjy0wEqmT9GUbFBpGUF6MTSOqe6r0zW8eo
         2Bog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282585; x=1796887385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Y/FGGYmdBiMKs1dseHS+wuXMrPm1jwzMLMtcfJZnRs=;
        b=KGvr+FV/4c7PRz9MeQqCzrqMMNsRdpkr8Uh3v3KMQ7PBrkoMyre4oyLnNo94yqlkG/
         RBDJOo+iarAVO2B6/cOeLmg9BlSC9l4dg0MGx7kefSoWIRSGwFZI2axf+0R0iVlL52Hv
         bXyvEjP3P+Xqd31XQmfchu7aFyeZTz21azmq4dDxE2/xTPtC1UeCbYiBCwOttdpSjdOR
         7YfcussG3+1BM1EzvlTrjQWn0axQQFKIpde/rk/J0zfCtjAz6Ep8nt7oB4lcqILB26EJ
         sg04rTNvUWmM8NiIU8oh/qqso0FwXaike94dU4gWMWJtLpdgedFid27ceASWB4VnsyxU
         eDng==
X-Gm-Message-State: APuU4Z9uqslvoLPY51tEZ7H/cmfv8DbAdaBRTtUSU/f2/VVhC9lB8ADw
	KhCaiKng5CWDTCGEu5N2emX+FcwUwScPLy4rGmKtc+FmogoK/zEaKReSfWixElu9I+GX5A==
X-Gm-Gg: AZFdTZc3dLc9Z2qWBH22hz20FaFwk9snqY11bL0Z+9LrT436Hd0YcDUgECLKSI3yEpj
	LLmhvJbT5QGVNYIWBnHJTNf9RePrVZGgehMMrDIZG7tFNRtM0ejAhiZ6n4WODP6zKlWS2KKIBRK
	jdM+yV+ScN3cShb7x1cuD8RLC+uFV8owS91fPw2Qe8iQI91hQU6om/Xz5noWFmeZ/ojEh04RUFD
	Q7VKr0OFocg/Ozp3hLQX1wcDhsgtgbA7oRh2kJ1THRm4QykNGeraCMwZ1xAvilR9p8RWpQJjjCl
	tDF5WJSy2a0v4IQhUOhKr/sQeOafE/qdPfbt4qwv/deGWYtfdjueSwDRBaGYUSjdmtkTDRvqn98
	JlUz/ex1aLiuSx1owHmkQwWgMPeZqOCmKOxGzvnHFWSCkBJYWgg33KHnHB+Msu9IQHETnxMMrSg
	oEw07Bl7GNVdd3ZM0E+mkDm1Ch/eW+/h8gX9g4qJc6CDS8cx9yq51RmmOVGFMpGFowpATh427E3
	HNXwlc1PFQAhVdK/EXvB00Jq56EpGVUIX4GvvefqOIftRS29hhPAxu7ZkUDLYX3DQIDKKkGVISX
	aefqu8y8FDMIQFJw9s5yBtEhAmZGZE5JjzzYR5pwq3HwprhWdySsl/McMkYww3h/mQ5XIs6qEEg
	7sJjfavJ6OVOGAJeXAFMWlcSkmXZd
X-Received: by 2002:a05:7300:10e:b0:386:cd61:23b2 with SMTP id 5a478bee46e88-386cd6124c8mr27382440eec.40.1796282584655;
        Wed, 02 Dec 2026 23:23:04 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm108171710eec.1.2026.12.02.23.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:23:04 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: kvm@vger.kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Huth <thuth@redhat.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	Sean Christopherson <seanjc@google.com>
Subject: [kvm-unit-tests PATCH] nVMX: Don't treat architectural VMX capability bits as reserved
Date: Thu,  3 Dec 2026 07:23:00 +0000
Message-ID: <20261203072301.274512-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Two capability checks in test_vmx_caps() reject bits that the SDM
(Vol. 3D, rev. 093, Appendix A) defines:

 - IA32_VMX_MISC: the mask 0x80007e00 covers bits 14:9 and 31, but
   A.6 reserves only bits 13:9 and 31. Bit 14 reports that Intel PT can
   be used in VMX operation; union vmx_misc already calls it vmx_pt.

 - IA32_VMX_EPT_VPID_CAP: A.10 defines bit 23 (supervisor shadow-stack
   control) and bits 53:48 (maximum HLAT prefix size). Neither is in the
   list of allowed bits, so the test fails on a processor that reports
   either feature.

Use the mask 0x80003e00 for IA32_VMX_MISC and add the two EPT
capabilities to the allowed bits.

Fixes: b1b808e74743 ("x86: VMX: MSR_IA32_VMX_MISC[30] is not MBZ")
Fixes: 592cb377db48 ("nVMX: Refactor the EPT/VPID MSR cap check to make it readable")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
Compile-tested only (x86_64, make -j16). No machine with VMX was
available, so the test was not run; the bit definitions were checked
against SDM Vol. 3D rev. 093, Appendix A.6 and A.10.

Assisted-by: Claude:claude-opus-5-5

 x86/vmx.h | 2 ++
 x86/vmx.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/x86/vmx.h b/x86/vmx.h
index f27ecd72..4247ac44 100644
--- a/x86/vmx.h
+++ b/x86/vmx.h
@@ -626,6 +626,7 @@ enum vm_entry_failure_code {
 #define EPT_CAP_INVEPT		(1ull << 20)
 #define EPT_CAP_AD_FLAG		(1ull << 21)
 #define EPT_CAP_ADV_EPT_INFO	(1ull << 22)
+#define EPT_CAP_SSS		(1ull << 23)
 #define EPT_CAP_INVEPT_SINGLE	(1ull << 25)
 #define EPT_CAP_INVEPT_ALL	(1ull << 26)
 #define VPID_CAP_INVVPID	(1ull << 32)
@@ -633,6 +634,7 @@ enum vm_entry_failure_code {
 #define VPID_CAP_INVVPID_CXTGLB (1ull << 41)
 #define VPID_CAP_INVVPID_ALL    (1ull << 42)
 #define VPID_CAP_INVVPID_CXTLOC	(1ull << 43)
+#define EPT_CAP_HLAT_PREFIX	(0x3full << 48)
 
 #define PAGE_SIZE_2M		(512 * PAGE_SIZE)
 #define PAGE_SIZE_1G		(512 * PAGE_SIZE_2M)
diff --git a/x86/vmx.c b/x86/vmx.c
index 99fc99e5..c2594262 100644
--- a/x86/vmx.c
+++ b/x86/vmx.c
@@ -1579,7 +1579,7 @@ static void test_vmx_caps(void)
 	val = rdmsr(MSR_IA32_VMX_MISC);
 	report((!(ctrl_cpu_rev[1].clr & CPU_URG) || val & (1ul << 5)) &&
 	       ((val >> 16) & 0x1ff) <= 256 &&
-	       (val & 0x80007e00) == 0,
+	       (val & 0x80003e00) == 0,
 	       "MSR_IA32_VMX_MISC");
 
 	for (n = 0; n < ARRAY_SIZE(vmx_ctl_msr); n++) {
@@ -1621,13 +1621,15 @@ static void test_vmx_caps(void)
 		    EPT_CAP_INVEPT |
 		    EPT_CAP_AD_FLAG |
 		    EPT_CAP_ADV_EPT_INFO |
+		    EPT_CAP_SSS |
 		    EPT_CAP_INVEPT_SINGLE |
 		    EPT_CAP_INVEPT_ALL |
 		    VPID_CAP_INVVPID |
 		    VPID_CAP_INVVPID_ADDR |
 		    VPID_CAP_INVVPID_CXTGLB |
 		    VPID_CAP_INVVPID_ALL |
-		    VPID_CAP_INVVPID_CXTLOC);
+		    VPID_CAP_INVVPID_CXTLOC |
+		    EPT_CAP_HLAT_PREFIX);
 
 	val = rdmsr(MSR_IA32_VMX_EPT_VPID_CAP);
 	report((val & fixed0) == 0,

base-commit: 1ec89331e95c64a9f4f2a56d27982cf7368a29cc
-- 
2.43.0

