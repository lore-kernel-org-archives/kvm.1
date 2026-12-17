Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543505;
	b=w4avzGlS86yrYpAZ8WQAC4Cc7sUyLI1oLrEeALDhySItJYYPHuGhWJs/DNz/3itOPTJY
	 1PvYUABc97c+RXv1qtTdzSwnoRC2d7g8JKIBKo0jk8ORwgYworC+dUVAea+9/iBXRKkwm
	 rj4AACL/KU4b1DJPHlJTRiQQqcgkXPHcnBC2hNpyI89E91O55tOoOEby4CezFMaxTqdXP
	 0FMrFjrzD2HVTtAfSybwAwzW14F+/fxA31w1rTJyiezjxdDnAR/+ejxGmRF8W8SsGedab
	 5YtHKIM/4eGLYONkThzGP3EUV6u8PhXNOGHYpZWDlSymNlREQBh5vTD60TrfDJ8Qspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pY5k7ErzrLhWc7DrlvPmnTdv9Z+DNth1jDcgKtmksZ8=;
	b=1VY7dO22qSYtTd2i6ZZgY7Uk+gFpX/ggWaO6I132x5GtzAPN1i6ZvluTxAnDDKd3dO4a
	 baVJVygApkrOdZPg0tTGMQ6/DvgfdIU6nIoQXvpiKPdlBdC6A1B35IebUV8PAXyF3ojA9
	 Zq3QNt1a/AYUEHDhGgl0Lv6sjSgkvoTd7YUQaImCOA5Rzh7KPvQXum8A1/RD9tBJA1HOS
	 gft0B72vhl4/kvODSq98vJWjxe7WLeGxKc3FaBLrNRD0tyU4zF+ob8/0vTrFq3soegJDQ
	 I2IJf5OYjGN3AvkxK1MtTso1BwVWZzKCrWEnGIrlMEulmNvjP8gVpK3j/dRbxSHR/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=myuTDpqo;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4ABC606A32E
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 21:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4ABC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=myuTDpqo
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413997581so654422a91.2
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 13:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797543504; x=1798148304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY5k7ErzrLhWc7DrlvPmnTdv9Z+DNth1jDcgKtmksZ8=;
        b=myuTDpqoYbr9767gF7veMm0V0IKNA97uOk4Po0bgq+DqLXuXjut99gbOoV/Uu4dBV4
         RAa02scybjJ58v02kVS7gDpfVB5SbWW287R19TE74QH1I6MxJakcZFFoPWXyvXiXHmNU
         xvS4conuNLor3tkpdGdtdN+kb5RLXRiGauEEajHelGIvxi6+SSDpTqYEj13Kjtuhp3er
         cb1vOLtTSVKYvC418NbA2Xmn4xMQDGK+Sr7f2f+PtspFXlP2aNURAQK4QmQ9gzpVmhzE
         h7VSZENzXyLgv+QAm5fzI3XloyOegCEZKxg1KgKyadvC3encYK63CPEB0mbunKAIV+PN
         2Kyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543504; x=1798148304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY5k7ErzrLhWc7DrlvPmnTdv9Z+DNth1jDcgKtmksZ8=;
        b=rDHJNRwHIM124Qh9vSMNiF7ohKbG62+sotub1q17AaZCO+PwxqRiWdohkEaYoBQeSU
         efanDY6f1PsvxbwQ1guHumuen9kdL1vxT2FIFgfsS0V6QTeHodo6U/G4C/DGDm9LuJNR
         O7y0mmnFFeapp35NIpfs9GD0Frz+qQ9DWW+bzfqjndj2z3KLh72f4nKK9NA/t6S+cFoC
         CUsNpJBjwDaeWuCzaJjqIhEF88VQ3TLYb4MIkJ+uU5N1I6nvPMQvxMu8EuOpii1jj+qM
         a2QyBrugI9ZyhCH7j6HBeJ6slYInFMdABAMJONlRy9vXjXEOyu1v+4nbmZ81730MLInH
         2pRg==
X-Forwarded-Encrypted: i=1; AL+hErF7EtYt6BXttE93SLX4fin4smmsoTHJtb8rb0bkMlMNL7YqR36zpf5o6S/o+5T7As4YdoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1zvwLEdBxOYj+HYq5JrVCmWgmGGx3pz56wmNFOBLUFQVImd6T
	sOJwRZUje7X9wAXKni6D9LnhPAipl1mlATIs/K0/p9nHw7+HLKXj+6y60VviSv3vtgY=
X-Gm-Gg: AZFdTZfbZP7ho4/KZCO7dCN85FMwKfJCFLc2ZiG4jnuoRMPv46ZMuit/tSmbu9HM/gR
	Z/d2sygFISSz47fdW1hJYu4xryv52M67t3QlQCV8Vh+d18y7mmHCRckWEuv2DKvzRYB3FrzGDYH
	UqpH6QvMzDxVvFGuiPczFvNTlM4Ucwy6RW6aM1YcOXdRqxthoCAdvmuI0066QGxrBJeqK1cMt2C
	nWo1Ar4QEc69nPi7EsZ2fUcr95QvcS4PFkpackhuyjNMz6VrXLaZqbAj7UXkU7Rc5Q9Ldf0G9HY
	tMJp9QZlJFAnYOEWeKiB8bh3jj9EN1tJjA0No9gTpb4gBw8I6p9BGZh26u2lFlr98dzDLvv2XjY
	xuvrPd7L8hIz00MI6enngNqXXMXqpsbhNaxxpLAxnRlTFSGBufusqVDDGbAw4IrithguvAY93sz
	wSxcklIKKcyd+7NNZcByF+4LzC3k7NyyKZvBDgpWZbPXTAkaI5/t93xdUQVpqf2rU88VHfzC6XZ
	o+cGrFOclaNe4SFfqT+LALJEhgOhvSsJZ9K0rMWmVWhD7ENU6lweqo/sPaPQvRS24mbqUokx4QV
	/9EVNxGlWB2MntTYj4ZWw7r3rvozLkhAKZJJ0VmTH531VabEADRNpM9aLHy3qaASTG1K5hucixU
	Q
X-Received: by 2002:a17:90b:1dcb:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b9701cebbbmr1992915a91.17.1797543503937;
        Thu, 17 Dec 2026 13:38:23 -0800 (PST)
Received: from p14s.cg.shawcable.net ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:38:23 -0800 (PST)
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
Subject: [PATCH v8 14/24] target/arm/cpu: Don't adjust virtual counter for Realms
Date: Thu, 17 Dec 2026 15:37:47 -0600
Message-ID: <20261217213757.2945959-15-mathieu.poirier@linaro.org>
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

When working with Realms, setting the virtual counter register
KVM_REG_ARM_TIMER_CNT is not allowed by the kernel, someting that
results in the Realm aborting as prescribed by function
kvm_arm_put_virtual_time().

As such, automatically set cpu->kvm_adjvtime to false when working
with a Realm and prevent command line argument "kvm-no-adjvtime" from
modifying the configuration.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 572d0e294b1c..a617222892b2 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -584,7 +584,23 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
 
 static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
 {
-    ARM_CPU(obj)->kvm_adjvtime = !value;
+    MachineState *ms = MACHINE(qdev_get_machine());
+
+    if (!ms->cgs) {
+        ARM_CPU(obj)->kvm_adjvtime = !value;
+        return;
+    }
+
+    /*
+     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
+     * to take care of it.
+     */
+    if (!value) {
+        error_report("Adjustement of the virtual counter is incompatible "
+                     "with '--object rme-guest', skipping configuration.");
+    }
+
+    return;
 }
 
 static bool kvm_steal_time_get(Object *obj, Error **errp)
@@ -622,11 +638,16 @@ static void kvm_set_psci_version(Object *obj, const char *value, Error **errp)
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

