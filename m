Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013386;
	b=gtOXihlrFfPpdAg/300zFwuRQWprlF0sosXZmkAYqJRRIPZebq+d1OLxdp4cm+eC4TKE
	 WCIfAcz8AgjQ/LcgHBeAGiW46hifDDtlRQuhr3b96tdqUJR92/d2vSGrtcNFXv+HEoOh/
	 rZmoQSQFXKbo7fQ8hcZ1sy0LK+cUfMHZCc6W9VjHGXa9Y6YiRK19MMbkZimtFsmhhCpZ2
	 X/NMWIkAk6DOoU825/dsIMT2WgEB7nwHgrfBoqzy8qNL4bTa8n2luu5Ijwl+wcfkSbt0v
	 e2iS3su8nUj7sBsK3a1G/g+oSgHrZ0hUAfcCLL37Y451LnB7wxnCGYXRP3Qwd3iErzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
	b=FN1ql/7wYYQ2WLhhnREZrDHVeEQhgW3BBz4uguCFIloGTgA7M3IXwrVwvXgLm0swrSdb
	 7ze6I6uVLn8RVIZfK2J2BT2gDCM6nmahVdmQ08bbarzfuI2SA0GHXcgzGiNlH2RNIZ4Wg
	 vwPHJvWPj0dAqPilC01RdOke+7pGvY0TZNZOXb1A2oKCGM3vdGzvylT14qUYz+ixEQyy/
	 6vNYAsg3FwBu5/tcqIbnV4GPibMcvY5yyChaWRJDVhSpzDUtBipXJZsMJcZt6aboZEGDn
	 etyAqkT1r/hUF82Aqemn8TQAyL2MGMa1cUbxk+zetsYZaikM4oJC4RwG3s2HWhY/XjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BPB2n1Ek;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B284D606D578
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B284D606D578
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BPB2n1Ek
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4b6c84feb67so836517fac.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013384; x=1797618184; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=BPB2n1EkWKVTl/v/CrrwoK4N+ImBCFzrywJya0n1t/YjZ6M72lBJAz6ZJHIQeilu2u
         DoU640vxm5n/FIZiYx/ZFv7sMlo0E5R+3wqhMlbYFHYV2nmOSI6CQt+HAN1QdX+wq5rC
         6RtimoKVCoFxhY0FbS3mTa4/xx3PWXt9zSjoA5RWssLqnkYFP9q+Te+0ylEExTnZsO8K
         sk6qvkigBfAsFpkffNWBKBvtxXvOUnml3wZmMvEm6USg8Ew9/2+Q+Onq7cgiUeD84eXR
         WhryEuoQSV2w4iVFYK8sxoeDOb67rbzL6qkEwzvgEPgXQW66vlLww/WLFPUldhmd/C2P
         255A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013384; x=1797618184;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx+YsXJqm1xSZ6SvHNJ2vm4brv+mOk32uMgvVasgqGk=;
        b=Uvlcy/Jasr/Bc1ZAVSc41TDEZNBKC/cRgS57CnLjFRXETUvq8brOeOzP1K7bAKgkW1
         iyLrtfvbezSvjwmhMtmOA3DixqoQJgCQEMd3bi1FJbJQTnQQLBbTo1sAExNf0rJSvaNc
         RrldCyl+l4fWFZP/UPAjYXYl0Z6Gz8xqaimtmp2ZrJOZZyOD7K35veNY61LjmgrmP+6x
         oVx8iE3H+tGSF358/PXpfnJ6k02h93AjoSzeJf0YFWJU4Y4tD+pHAG/vSjGtS/16AkdQ
         mhDZlaFp+4wTpg0JoiP7W7ww70p7+aH9Wsqq5QyDx7rAW5AYNlwcp3PNMk9x/cZhfJQo
         k3VQ==
X-Forwarded-Encrypted: i=1; AL+hErFLImmXWGbQGhu4w1znMrtAlDPW0UXI5nkmclFaVjesnBwqVfY8l1duPdzsoV08gEf4CqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kGyWZxIQrCLm4xmvtT06g+FdrU2V4f7phEDg7t3iBhQhmp5FU
	FC5EswtnZBdH9EixRqIsht7Dm7OZ5vK+UQ4H74A2W2q4WPbdu2cz8XcSYYKk5Q6rkM2HgBNuZu+
	lwMDrdv0cDOaSElCXG9E9QWBMKg==
X-Received: from ioof4.prod.google.com ([2002:a5d:8264:0:b0:9ce:2f72:b1ea])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d1:b0:4ef:2584:78a3 with SMTP id 5614622812f47-57fc62a02e0mr4642653b6e.52.1797013384459;
 Fri, 11 Dec 2026 10:23:04 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:26 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-20-coltonlewis@google.com>
Subject: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to
 resync filters in process context
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, kvm_vcpu_pmu_resync_el0() only scheduled
KVM_REQ_RESYNC_PMU_EL0 when called from interrupt context (such as an
IPI reprogramming host perf events). When perf_pmu_resched_update() is
invoked synchronously from process context during vCPU load/put to
reschedule host events around guest-reserved counters,
armv8pmu_enable_event() calls kvm_set_pmu_events() and
kvm_vcpu_pmu_resync_el0() in process context.

Update kvm_vcpu_pmu_resync_el0() to call kvm_vcpu_pmu_restore_guest()
directly when not in interrupt context so that newly rescheduled host
perf events have their EL0 exclusion filters applied immediately.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 8d8cfc71408db..4967e67b63989 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
 {
 	struct kvm_vcpu *vcpu;
 
-	if (!has_vhe() || !in_interrupt())
+	if (!has_vhe())
 		return;
 
 	vcpu = kvm_get_running_vcpu();
 	if (!vcpu)
 		return;
 
-	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	if (in_interrupt())
+		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
+	else
+		kvm_vcpu_pmu_restore_guest(vcpu);
 }
 
 void kvm_host_pmu_init(struct arm_pmu *pmu)
-- 
2.56.1.987.g2ec0ab4260-goog

