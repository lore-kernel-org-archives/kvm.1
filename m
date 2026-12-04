Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374100;
	b=SKj+6RKDi+rZrVy9LV/UBN+OS2MV8u22v5nj9J6mjqxqPBrG3+hwwr0aIghhP6AJkxwR
	 8ayFuDZz5osVoSPX1SZw6P8Z2SPsDGrvGP12mKcDqc3vVwZTvQf6ykKGoGnIZ93C2naIt
	 NdOZk5NnYbahoiQkxKAtyQTSGWlJSC4GXX/3yxQIYpMQ7/jSo1curfbnTIgBTVo94jP8i
	 x92/LKqwO0SU8gMwNb67aPpowPAAJWZXwFGtQ6pXf/DiEfOkKMVXQWbcwVOoenVX0wxCc
	 Mpn7Ri2udwMLWwmkO27mMgB4tPgNC6RlbrYqJC8OG4mLJh9UQku1AoPvT7fJNH8tU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
	b=MlPTAa1CFVkjBpT8bl20GACjeQGqdoyHWTsUW4TuahcQJtT4SEfrZqn/NARCU0YyRS/F
	 fx3xxb1QECEo1krxuoJjFfBaBtrBIBHsTxsBNGBfYcv6NoDQr3f0syGP7WOB0PErI80eX
	 QYUGJkwLuJ7/CSAEGQQDazR9oRg/ive/qWWPSQWxfLJF2mKw+OvVRrMqtVKv465BlUVIV
	 l7UgNu2+lcc27V5Zq0Wxue2UYni3DGWhTreZdC0NiBGAVHl6FBYOaGZWrcH8ncp5TNd8W
	 XUxNqiH+MwrKBeSfISKANGXA/HH/5Lrf42dlKIxLqF4bWYU4YdiJCoej8Y9nBxIjjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4B6Jf0Q;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E76606A691
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E76606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=W4B6Jf0Q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so446893f8f.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374098; x=1796978898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=W4B6Jf0Q0h8C5MXgrdI/KTBhxPzcaIC+H+06jMRijm8idwSZoYIZv/pOdJC7ozz/nz
         +Vn+sUCuFV5IyFWLFNCFHyztGnMQqYc1ZuP/CMRPgfJBblyZSFDT6oIwoDlyi/rE9iQJ
         9L+ptgi/BYH1iAGq3LqmtOvZaFlQbGN1036JIJmb/8G/2U/MY5pSBcUnCPV5MiGAN1vB
         0otxVkFBEieD1E5SOTuKXgoyWHbSqpzj6iNsZ29Ual9OsLgYbPuBTiuSHeeljHA+Vt2q
         Ai/ajY/O+tbaxvrk3ULyfIBwAibR2zaxIPw5Hk5nPatc9bL5F2NAbszj84iZOBX0utos
         Cc0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374098; x=1796978898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=dXOhcuATNMl0VQaYQ88HCqlPc64lJCjsaDR523jIYpBpL5jFVlRPpZIt4znyA1HvrX
         o8CrzEpIZUDaYcI910JRCcLWWVosglIInh/3XFfOFXVRiu/25RT69t24VM/cx8ab9OJz
         bPIa/8KxZHMMa8/y+m1hOTAdL0fcGtArhXuaRjh0kuh8Y0uEVTgxeOUD2i0blWBIGlrq
         OZNugdKLGPWfqTDwhAcImuzyBl0nbbcLSUc9hpS0RMhaAQ0MI7n14/JXW0iISJMcFi9j
         rObtQUfL4B5+MqgwpZmCOcrSfTpBjH4Pi4p+49n4dLAt0XO9TYZi3Ni0Nzz4T91exif5
         c2Ag==
X-Forwarded-Encrypted: i=1; AL+hErFtqt10fqWAkSVQyxT2XoYX5+qrpqzAiE4/jafBnnEi/w4Tg6FPT0wUUQ5Q4scOucM1sbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/woLLDuAHxjIVrwK6WMtGu8s8abLByQORJjSOvDHvL9f1pEUyY
	H7QLBqZSeQVJX2XDIhNdMD+otMRC9mlY+dNCBBjjk+0BAF135q5iWtqb2XyuJ6cAQ5U=
X-Gm-Gg: AZFdTZex7pylP4VMZr4q5ujowKpNiG8upteMgfgBWRqfF3VsxC68d3jM1Gz5vzVgoww
	3pgNs0N69aXqiCqYMnf+1p/Z06FPPIeoXbwPBsBLbqURGq/VUzC/SH6kE9UC0jQm0uTMcDUJPXN
	KsoUlwAMR2kQCCqnaNqd4/bBskq3iyKUaTIFGOAsZulZKj5czjsjx2lUtiGgRo/ysj1D0ioPvjQ
	lSUuD/N/mzRhlA2ZUXKEKI8heJ0jRCqoHnT/hR9wLG65Ynyr1SQDMWk4S9+BkR/hp2pkXzsChca
	A573y1IH/sPM8iWxkBsgg/FySQ+Heer4oKXGGT2NkWv/k0nXacqvG9fYD5XPBNWXrwzhSGuodgX
	KijhgXHvj5NvbQs8A/X+/PAgGmx9vtN5qlSfHUKdKBpZH/kMJFsdZgFcgSYO98P8m27woefrJS6
	5VtPufJ2dF4+yH8jPwmpLIeSpwXkMfL/2FOZTuo6I22LPUXlIatbmVKQAcp+fs4bgUPW4zKrhyB
	bAwmXNSSAjyXty60gPFqbu/ZDj4Yu96jS5A4JaH/9U4fgoMjY6Om8/HrPs2yed66OmfxYk9Q7a9
	LXtXUeeYmDnOoLwQAAU=
X-Received: by 2002:a05:6000:98d:b0:4d0:97a8:e1b1 with SMTP id ffacd0b85a97d-4d1eb4f8be2mr1986780f8f.57.1796374097962;
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c8csm3852742f8f.2.2026.12.04.00.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:05 +0300
Subject: [PATCH v4 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
 PMU
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-1-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Sashiko pointed out a sleeping in atomic bug in
kvm_pmu_nested_transition().

BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
 kmem_cache_alloc_node_noprof (mm/slub.c:4679)
 perf_event_alloc (kernel/events/core.c:13522)
 perf_event_create_kernel_counter (kernel/events/core.c:14500 kernel/events/core.c:14477)
 kvm_pmu_create_perf_event (arch/arm64/kvm/pmu-emul.c:743 (discriminator 1))
 kvm_pmu_nested_transition (arch/arm64/kvm/pmu-emul.c:1360)
 kvm_inject_nested (arch/arm64/kvm/emulate-nested.c:2932)
 kvm_inject_nested_serror (arch/arm64/kvm/emulate-nested.c:2984)
 kvm_inject_serror_esr (arch/arm64/kvm/inject_fault.c:365)
 kvm_nested_sync_hwstate (arch/arm64/kvm/nested.c:2245 (discriminator 1))
 kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1560)

The problem is that kvm_arch_vcpu_ioctl_run() calls preempt_disable()
and perf_event_alloc() does a sleeping allocation.  Fix this by moving
the transition into a vCPU request.  It is safe to delay the transition
because the request is still handled before the vcpu runs again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232776@kernel.org/
Suggested-by: Oliver Upton <oupton@kernel.org>
Fixes: ae323e035801 ("KVM: arm64: nv: Reprogram PMU events affected by nested transition")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: New patch
---
 arch/arm64/include/asm/kvm_host.h | 1 +
 arch/arm64/kvm/arm.c              | 3 +++
 arch/arm64/kvm/emulate-nested.c   | 4 ++--
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..6a22156c9107 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -62,6 +62,7 @@
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
 #define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
+#define KVM_REQ_NESTED_PMU_TRANSITION	KVM_ARCH_REQ(13)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..fe5e4e47b935 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1310,6 +1310,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 			return 0;
 
 		check_nested_vcpu_requests(vcpu);
+
+		if (kvm_check_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu))
+			kvm_pmu_nested_transition(vcpu);
 	}
 
 	return 1;
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 39136a89d74b..ee71dfc4b861 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2837,7 +2837,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 }
 
 static void kvm_inject_el2_exception(struct kvm_vcpu *vcpu, u64 esr_el2,
@@ -2929,7 +2929,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 
 	return 1;
 }

-- 
2.53.0

