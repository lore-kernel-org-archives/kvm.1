Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847411;
	b=UrTG0pxC3117xIhXwLOpvnZ5PhTLZV50plKRy17MaQJVYIRLhB8P67Dh7VZ7hb/892D4
	 bRThpd/h/O7Uruse+fXVgFeZwxjo9K28gutSmgCjkBrUl43Gfr9ipl0sOuj5y4l+JxmhD
	 BWNfTSZ8GV3MnsLR38PVmb9IDfrfskiyOOar6saMCDAdYSF7ZnJohaynnoFk9icmq5gzW
	 Sbj0kk4AxSVXjf9zq0Azr3bdnTUBTv7ZACtdcAlp9jYSLZ4G6QewHovVIIOxOjXGiKOdi
	 LGlYXFi5fyCESUPNXzJjAvqaDnVnooYPZQxENgqgQ6ScZoC0Vh5FinSVEBaneEHL5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UlcZohw+mOCF48OuQpLKGjUrUqfIofsmYZvgLPiU6cw=;
	b=5ilTFNDe1FFyvGBJHkKsZOUdOkjLA6TcRNoSzbbR7yXjPVXsFKHoWMWdNOUEbUIyTRGY
	 1uceGIb6X6ZtFiJ0IOmWx7YXry2vEVJmcfEw4x8Ngb1gQDmZDG1/RzTLpGicrGaMf56rA
	 h2SpOk/1mSumeRTHPJxYdvHIZwC0EN0e5ZTRFyq2DbIWuwcxtxE1N0NuOM88zQ7dWylv1
	 VLoamuIycjp+Lw190nGAL2Jdh14q1KymCa+b7EfGckB+OIyU5pYijqUHJt73wj57Qh8JY
	 CgNnyk2j1k6rKy687hCV7eS/UvIaEjiURDoVEiC3txjNhD58A9RT8iuR8pZIAEpm7Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rmaLsXq0;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76D3606A32E
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 20:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76D3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rmaLsXq0
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0426a65e0so8374135ad.3
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 12:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796847410; x=1797452210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlcZohw+mOCF48OuQpLKGjUrUqfIofsmYZvgLPiU6cw=;
        b=rmaLsXq0mDLDsDuWQJg38uvVcXzSRM+4jvYbVntuYmj41c/BgIijzC4+FCbwrDJWQL
         zl+jHS6PePwhX4jCC2OCh35VUNyrG7bCX7JVb2oJ1DiX9T75j9RA01PcaHaaYBkx7Q4Y
         ffwXZrCXTSXFM0oXPf5Xy2UV3BKUsmeXWAMRnfQr0H83ehA280OvIijy7KnZSVSvaMoG
         ebJ+ZAI11aABQZy6fzERbYmkcxboFTwlVvgWE8x14q9T2SpwhNT0pDdqNChob4VczVXU
         GwPWNbJNKaQoVrgyXwfjWSb0h24oMeJG5Q5A5g64pd7Fx81bIh/4x9TaQTWXmxRerYMR
         V9nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847410; x=1797452210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlcZohw+mOCF48OuQpLKGjUrUqfIofsmYZvgLPiU6cw=;
        b=WVMJyFZOt7vZ3AKu7ZoESYdSUZzDw79TCACuHat4i6U7Sqn4gl1Yi3HKVIbMKK/LzD
         KT6LITuq6XMoURRF/Awhf1V4MTkZOOIQ4eqRmhEemK92+tP0Q+1Anj4CUXi188fTkFZG
         ZUU5HcI1magmA0NLk0hCGnAXMtcoDqNoICiFt2ZCHoZYWfwXOzUTrQ/k1gUHTFkJrb0P
         hZPYTqueITes9FO1yyvpFT1Wdi0NSV5EmrHS5TojandeUQOaNpHPQh3hFeeW5/WewCs7
         SuSZePfdI0W5BrfxSiKpfwSMoYwIGGV5mmLf2FA2XzyeD7TH9JWW0roZ070Ko2hAa9jY
         yWfQ==
X-Forwarded-Encrypted: i=1; AL+hErFEg+d8veJTHZFyAYpiCaD00s7+25B8WCjTn71tsHpxrYNA+aV4cBuPZsJN8yd+mtA3JBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGeS8VZpENjN4ijmKzTwBih2cPHPeXs6YDx5LiaiJhpIKsiYGr
	Y/Lr4rzeovAFBLVnTGjTja+oMw5Oh4DCU80AJarm4eylJFE6XJ/6Ketrj46Lv9oh3HE=
X-Gm-Gg: AZFdTZejlQrDA1o+GBmKs2AVo+s3tisTwMEskFa2w7oRKd3t1oxFYrzr1aMaT6Jy7GF
	4j9GuNOu6k/xn6Uq60s/g4rOiC1S5naNPxR1KDPsMLomPIu5jRi0x3P8Rh73O8e52JXaFbwRzUf
	G3lPAC1cMamakWcEbtIsgEE6eYqS3Loj7EbrUqPFkoKMSAa1VsFF0JIOYvwhMFzSIIdiJg/7mAu
	PkWWXoGPSMJmCKInVnWaUrd8Ya08zl9zneD5iZD0bVSfSlgFRUZJOJ75FyHqOOre+IA5tsPq/Ck
	4UKqkC+Hsi6gLlKNkrNPd38dQhLuivcAmazNF+qYdY0q/X7YvXXCIAWpRxp9lQVnFfc+fMBnJ33
	d4PtQmWfhAElFj/U9yNlkqWrU7JQ67chJ8myc4jO8KyqQFZKzUSoVsILOzY0GP7RCI4JHP2TLZS
	tlUhcnGgcxuJ7iwAyQLj5ThuMAacTC0ItiWr9UBtiglxfsBa6RxymWNX1nEAejl9T6ryzRVESth
	fkSL7HjFLP+p8Z4IEJC3mUffM6jA1xtMGawuOvJVEX8H2wklC8Fvu9cyXbtZJWq68qQ6lw2KPhA
	7sQke7mCFy72YcDfZgVKsW1gJyvkPSo6g4TycXqoazX75kS9ZOA4M6q+cvV6Jjy7zhizCXZL3jO
	W
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f42c576c49mr37235445ad.67.1796847410096;
        Wed, 09 Dec 2026 12:16:50 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:16:49 -0800 (PST)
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
Subject: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter for Realms
Date: Wed,  9 Dec 2026 14:16:17 -0600
Message-ID: <20261209201627.358877-15-mathieu.poirier@linaro.org>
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

When working with Realms, setting the virtual counter register
(KVM_REG_ARM_TIMER_CNT) is not allowed by the kernel, someting that
results in the Realm aborting as prescribed by function
kvm_arm_put_virtual_time().

As such, automatically set cpu->kvm_adjvtime to false when working
with a Realm and prevent command line argument "kvm-no-adjvtime" from
modifying the configuration.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 572d0e294b1c..a292e6e96f87 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
 
 static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
 {
-    ARM_CPU(obj)->kvm_adjvtime = !value;
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    if (!ms->cgs) {
+        ARM_CPU(obj)->kvm_adjvtime = !value;
+    }
+
+    /*
+     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
+     * to take care of it.
+     */
+    if (!value) {
+        error_report("Adjustement of the virtual counter is "
+                     "incompatible with '--object rme-guest', disabling.");
+    }
+
+    return;
 }
 
 static bool kvm_steal_time_get(Object *obj, Error **errp)
@@ -622,11 +637,16 @@ static void kvm_set_psci_version(Object *obj, const char *value, Error **errp)
 /* KVM VCPU properties should be prefixed with "kvm-". */
 void kvm_arm_add_vcpu_properties(ARMCPU *cpu)
 {
+    MachineState *ms = MACHINE(qdev_get_machine());
     CPUARMState *env = &cpu->env;
     Object *obj = OBJECT(cpu);
 
     if (arm_feature(env, ARM_FEATURE_GENERIC_TIMER)) {
-        cpu->kvm_adjvtime = true;
+        /*
+         * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM when
+         * a Realm is instantiated, no need to take care of it.
+         */
+        cpu->kvm_adjvtime = ms->cgs ? false : true;
         object_property_add_bool(obj, "kvm-no-adjvtime", kvm_no_adjvtime_get,
                                  kvm_no_adjvtime_set);
         object_property_set_description(obj, "kvm-no-adjvtime",
-- 
2.53.0

