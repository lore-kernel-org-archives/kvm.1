Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653959;
	b=aKFcAhuyypnL2K/B4bWeqC6sKRootblg/yqQuRGWZII0PkzXg7O4aM3cEuWDYPiy41/L
	 9DIrkDmkD/rkJlgTsPUCa1fjGp+pQ3hnd6S+NiG2WVN/gkBkKe4zQbKysTGnOKu3O0Vi3
	 zneyCvGdTMceshVXC2tfVwrsSPtVULNGKXP0l+EO63khZQ6oKze5B7ocLgnvpO8YSVuDM
	 WTHh3KRcW6KdyUMK6LeXeop6J1YRHYOPec6kQrIXQaNfk7Vm4Oai0aJ5IMfFd4HyTUq0d
	 OtGt028ldp7ebzV8B8H8NSVVCO2/AiLMGvhWrZrmlOwDI6IH3cOKiKfE8U5C+f4y2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
	b=sW68g0MX35xZzZWtQo4tgEayQHnTJsjUz/Vhkna7MSWulYMXMLgU+zT6ugsOd9voYNCh
	 OnINzMLsSzi6MZbBhTnY2BndQhgsoIuRrMFYj4TfcH/FfLeMmOyzQQIbGooE0v2M6JyYr
	 evCLIxOORNBJAjGIm+oDjYeB6/sSZInxoDz3AkTRmOiCuX+vl+EFWKjwIk9N5k5ELTbnk
	 PIOM37CO6DHbnmjfltpP589WB5p7IcZTHjOlKPrsNH8cSkN852JMReCsHY6w9iXIMBb0S
	 2rpb35v9dCnLd0ZgJ9b2OQ++SYbEwnfro4/2I0dU3L8HNTTyeuLjH/yPRK3OtX5GuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362AC606A31D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dsotfQ3y
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so482976b3a.1
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653958; x=1797258758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=dsotfQ3yV9pur/SgjCN4z5AIcqw2lTgUI+26UrexMD/GLozPO5AvIonFL4jJ93BkAz
         yT+Y3ETn/aa6u/C2oncrLKSs9C0ZGqAd8/SRiEzC1VlplMjo0QoFJNG75TQEHFPAaVRh
         MSuM4z/DGtDLS/vcMJHb7YCrzXHmHQLntARObzhWPf56/M9nFlBOjhw9Vbo7E3P1HpAd
         LWfopO/tbT7se23psfq4dP3nnBfeZWOxAAoNg6eN2InV0AcjtsEdLDJyZMGbgImj0p9h
         61avB6VY06TVNrKKmcVb81meMn7BeFXJbp6pQXfuEm8zNt+1w7iRSA4Ja4cCUiAR/41v
         AMRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653958; x=1797258758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=dweolohAAx0hQ+/RxOabgiJncH8y7GZP1Vhbi3z9131miAa0VUCBus53Sw6RJ4nIJF
         5STy4K+7GRdysNKs0wCh6FzcUXkR8uOt98G5DUnUX8dhCoSTXCsgxiznEsDf4IRYTFqM
         JWPjPdiq/4diXvE5V9O7nqiL3kQoSlw2krYKSTPaFJ7Cfr9VFdZbxfrkz5y6VseXoKmu
         XOIkjhu1IIt/cKyWD57DllE4jnNjVy+4nS2SCPXsc+SGesHS0y4FBBeD1U0Pom8vaIOa
         gUekkpxyGVaFp1AzRH1JxaqDESbqq3TOEbm229T2oACdtflqMDk9kFRMTnfh+asqVMQT
         tFDA==
X-Forwarded-Encrypted: i=1; AL+hErHEvx816IpyxxmzkmEA1swOQY37aMCxwB9kNMEMjXMKiZ+Nid0QqIVAWKfAb69c2pLDCRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7xHyJSAE4suKtTnptFdtcJXVQeMOA4Pi3Svz1NYQC+LXf4Ef1
	eyH0pY1q41TaT5YAKWeLYsjbBQKxtMuFoNrhkFPh7IToz6NRcT/ND+JS
X-Gm-Gg: AZFdTZdeuXvId8H7eeT7H84GBpicFdRYhAzHIOTFsFGlzWXOxBSn+gnPBYwtwQjAYr7
	+K4O9b3a+pWezxUnRejBreS2ZaAbonLzu6bXeC6txG+42+U62vAlET4DDIxV4oexvbFqAldslmb
	yOrPvMaBnqQz2/j3KpF6j4PVZL56Aq4Oy/FO30f9ZIENpehav7s2UrrP3DnYPM50kQd1U8UW3aY
	TyzM3D9c56wfQ6MwQ9iyYO0UYcIKuHkUI9f9xZO47VLRKN3W/cqR7CPFWtHzu7WtQd1b4lZo1L9
	0UFovWQCwb61xCaXOAYLv4+EXkYjAuVsSY3FOrl5HFuLQKjaAC4RHaUbYij1+uAU7IIlrS8Vcch
	ieIj/6WzWopzi6ddImBBvFbU+Ubi6uPJNe8vbWoj+ZlvYcQzK3c2FO4OIFOxrvTZuvFu9dHml6y
	uUj547gJiE8nfP6aKZHpyW6amRKzkC+KKvt7MYTPWY6mfMbWeWrj6744xPh5+1/5olj37XeBN5U
	J3HCplXG2G93LVvTQGXe6+WdGHSdj3Vnnrme5Djqpj3O+z2QYC3po1/CIgIUzFpjTlxBdpN81xs
	wdtfUsZwl0wcoAzb7QvCeNmzQl9425ylM5mdxMez8ZfSvUFjDD5Z
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr9995859a91.5.1796653958427;
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
Received: from localhost.localdomain ([2001:569:fe33:d600:f41a:cfd7:aa3a:31b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm7059360a91.1.2026.12.07.06.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
From: Kenyan Nagy <kenyan.nagy@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: arm64: selftests: Verify resumption after a forwarded SMCCC call
Date: Mon,  7 Dec 2026 07:32:10 -0700
Message-Id: <20261207143210.1445-1-kenyan.nagy@gmail.com>
X-Mailer: git-send-email 2.36.1.windows.1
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

From: Kenyan Nagy <kenyan.nagy@msvu.ca>

test_filter_fwd_to_user() checks the hypercall exit and its metadata,
then frees the VM. It does not check that userspace can supply a return
value and resume the guest.

Verify the function ID in x0, write a known return value to x0 and run
the vCPU again. Require a synchronization ucall carrying that value.
Reuse the existing guest code and conduit selection.

Tested the selftest built from v7.4-rc3 on Raspberry Pi 4 (Cortex-A72,
Linux 6.18.60+rpt-rpi-v8), with HVC and SMC at EL1, and on a modeled
KVM host (QEMU 11.1.3 TCG, Linux 7.0.0-44-generic) with HVC and SMC
at EL1 and SMC at vEL2. The modeled guest exception level was verified
using a separate diagnostic build.

A test-only wrong-return mutation (0x12345679 instead of 0x12345678)
failed at the expected assertion on the Pi and in both modeled modes.
A separate SMC-only mutation also failed in both modeled modes.
Restored binaries matched the candidate and passed again. Physical
nested virtualization was not tested.

AI assistance: ChatGPT (GPT-6.2) helped identify the test coverage gap,
draft the change, and prepare the qualification harness and changelog.
The work was prompted by downstream ARM64 KVM bring-up and the request
to extend existing upstream regression coverage. Claude reviewed the
reported physical result and suggested additional mode coverage.

Signed-off-by: Kenyan Nagy <kenyan.nagy@msvu.ca>
---
 tools/testing/selftests/kvm/arm64/smccc_filter.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/smccc_filter.c b/tools/testing/selftests/kvm/arm64/smccc_filter.c
index a41ed3e01..4e1aaec1b 100644
--- a/tools/testing/selftests/kvm/arm64/smccc_filter.c
+++ b/tools/testing/selftests/kvm/arm64/smccc_filter.c
@@ -242,9 +242,11 @@ static void expect_call_fwd_to_user(struct kvm_vcpu *vcpu, u32 func_id,
 /* SMCCC calls forwarded to userspace cause KVM_EXIT_HYPERCALL exits */
 static void test_filter_fwd_to_user(void)
 {
+	const u64 ret = 0x12345678;
 	enum smccc_conduit conduit;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
+	struct ucall uc;
 
 	for_each_conduit(conduit) {
 		vm = setup_vm(&vcpu);
@@ -255,6 +257,15 @@ static void test_filter_fwd_to_user(void)
 		vcpu_run(vcpu);
 		expect_call_fwd_to_user(vcpu, PSCI_0_2_FN_PSCI_VERSION, conduit);
 
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[0])),
+			       PSCI_0_2_FN_PSCI_VERSION);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.regs[0]), ret);
+		vcpu_run(vcpu);
+		if (get_ucall(vcpu, &uc) != UCALL_SYNC)
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+
+		TEST_ASSERT_EQ(uc.args[1], ret);
+
 		kvm_vm_free(vm);
 	}
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

