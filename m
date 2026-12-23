Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029516;
	b=iWOdLWmIPpUf3c+B5pYITqAt0yD/EzhEaO3TbRYcAfQVqeZotOL8l0th/y/0s9mxTC+3
	 ozdiBedgG6N46B7MqE1GTty3n4FEqOC1OsBvDBM2GO3GgoUqnltNbWfMUbqCZs5jUuApa
	 xTQ9aQH4IMJVIEKDCV4s+TkSZrsyTJNKSzdglRe4mjfF8mtLLQijgB1b/0PhNGXUJ4j7B
	 PZxmB+ZzfWr8HpKErBd6d3PrNwA9zZN5+SJQwm7icygPv+1WKQtsJWz2Mswp7FrADQ6OY
	 M03Z9qCvhCmmmINgjq4VM82/2gnVmCuItLsZfP1UxW7VKJ00awD3LSOKa0hwcUlvN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y984BOa7G5JfmyHmxZMwpge8hcToPjJBFBDzRFvhtEo=;
	b=RE9Oku6Cv+OjJmOl9LZXq37kGt0sjYoi4sfOOXQ1+rF50P6Efpw5DgZx2u5alM8k9T8f
	 0ZYDXoW92wynliWxmCXz2ejWGSweekcLmMZqsC5E52QwcG6Cikg6tzRQ7HpRzz5KPE8y/
	 BZGH6P6MwUVGJT6bQ/PV2um1KaSKdoid8WARTB/O8zHdzm4raMLsNk/chf/vHOeel5JTv
	 sG7Gj+CXAMv3dnununHbHXbwql8Rg+uzPBlDQ8Ao68WKaxikuUHIsRFRQnuFWEAj5WAPR
	 YO59NrgY1T5hnpYIbNSiwlKRE3TfuHixTa8pDDJYUmQlfQsDFdZlKJ6XnZUprLrAbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPGUL4qC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30069606A31A;
	Wed, 23 Dec 2026 12:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPGUL4qC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79821F000D9;
	Wed, 23 Dec 2026 12:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029515;
	bh=y984BOa7G5JfmyHmxZMwpge8hcToPjJBFBDzRFvhtEo=;
	h=From:To:Cc:Subject:Date;
	b=aPGUL4qCKvu9IRC7QU0CLQlYRYNHHJ5DOlooxSYezqr2obuvalkSO+7IEMeXy4R9R
	 +4T+8E6gOKjYzqYj8otXjutMCmJkam0oEZ70tYaWRsgBzDRHIO3MZas3EggeG4V+O1
	 U8WMTyLo6gnriLnEsasGEVxJQaVp5VIFFv6ybkCTY55HNH0i+EKqxXkFxc2AwY7ILt
	 AK9fZmjKgCIZaD6joCaGo9h2y3Y3rLze+oymvVf+hp5OVT12DQ4UV94Qdn56ch5P+s
	 1U3fgkW8BNZY4pidB20o3qn5tIqFxTMOodTD0eVuYYl6ecPy/zHIJc2d5Uju6SNGUd
	 kFbfNx98yL2Aw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-mips@vger.kernel.org
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot be hidden
Date: Wed, 23 Dec 2026 13:38:30 +0100
Message-ID: <20261223123830.13763-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

On the Octeon III CN7020, guest Config1.FP still reads as set after KVM
clears it, so the guest sees an FPU. Unless the VMM enabled
KVM_CAP_MIPS_FPU, the GSFC handler strips Status.CU1, the guest takes
Coprocessor Unusable on its first FPU access and hangs.

Fail KVM_RUN with -EINVAL and a message in that case. The check reads
guest Config1.FP back from hardware, so it only fires on cores that keep
the bit set.

Fixes: c992a4f6a9b0 ("KVM: MIPS: Implement VZ support")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/kvm/vz.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/mips/kvm/vz.c b/arch/mips/kvm/vz.c
index ccab4d76b126..d9532e432b1f 100644
--- a/arch/mips/kvm/vz.c
+++ b/arch/mips/kvm/vz.c
@@ -3252,6 +3252,18 @@ static int kvm_vz_vcpu_run(struct kvm_vcpu *vcpu)
 	int cpu = smp_processor_id();
 	int r;
 
+	/*
+	 * Some cores, such as the Octeon III CN7020, keep guest Config1.FP set
+	 * when root clears it, so the guest sees an FPU. Without
+	 * KVM_CAP_MIPS_FPU, Status.CU1 writes are dropped and the guest hangs
+	 * on its first FPU access.
+	 */
+	if (cpu_guest_has_conf1 && !vcpu->arch.fpu_enabled &&
+	    (read_gc0_config1() & MIPS_CONF1_FP)) {
+		pr_err_ratelimited("kvm: guest FPU cannot be hidden, enable KVM_CAP_MIPS_FPU\n");
+		return -EINVAL;
+	}
+
 	kvm_vz_acquire_htimer(vcpu);
 	/* Check if we have any exceptions/interrupts pending */
 	kvm_mips_deliver_interrupts(vcpu, read_gc0_cause());

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

