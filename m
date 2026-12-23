Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047021;
	b=Nl7EcDGYNL/WBJjnAX+ljLieRNCm7V33ygWhHG3U3bJ52jIBm/Y0swFNzg/P1rjfX7MT
	 SfdrO2E/Bq8baAHzRmcQnMLqnHJfEjSufZkqDYRWX9Q11eAmoH0rHPtcOa5OSBp2zPZNz
	 HYzXZxEg6EU3gFOo3PdhWKWoENGUbfmflCFv6UUaa65l+2+C6cP7Pd9jtIzpjf5nPnCBx
	 zd+6soY+cuM6Z0KnPNmugolzU9yYJoLrBhLjsNht0Je+X8YaVQdLv6kEKkcui5t5tlbLN
	 AUOmtZB0/7X2OKqx5d519nRcjdriqzHVx5yZ5j5l2G5GACJM/M3rukC1E8tWhweQJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/jh8KD+94y1MbSHGxPhTIm656pTB/e9FqGLwByCafVE=;
	b=Se8M7yiaFGV2pzrXcZkNSjExk3noBqmFuEoWLplymDydUaTki8a+WGaq8VSmknNAGfHs
	 ejm7jp3zzI1zPRdleU1e/w8cRlCeE8vVFjwA0s3V7x8tIZJ4D5TF4wkDWmiI4Hvr+RgPF
	 qzc2zQrXdflZO/0tH/YTQRoFIkk5YctQfKHLjl1jnY8lyMVojeKN4bsWvRidEjbrvTk5Z
	 LWRcrSfdUMsENM6LeGz/baKzzH1VQyeO5XuTjIsWz/YyZs5UW7ou2uVfXxl8m6XdobZGN
	 4l+86ex0HEApqt812aNgLX2XN9ZNe6dRVQ0I6n1XYwKN5ctOk59Gu5LJZ4fPiLL5ZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhCV1PjA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819BB606A336;
	Wed, 23 Dec 2026 17:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhCV1PjA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E061F000D9;
	Wed, 23 Dec 2026 17:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047021;
	bh=/jh8KD+94y1MbSHGxPhTIm656pTB/e9FqGLwByCafVE=;
	h=From:To:Cc:Subject:Date;
	b=KhCV1PjAaackN1PqvX6g9DM9TrC50+49ToMvN3S09h8bA2V+gHM+fEpfmWoP0L5vT
	 vtTmnmab8bPslgS/++Pa2tObEntERJjRbreZd93GCauc88CcINaE1dMNnRchthh1Fl
	 tJqrmVxVJDtNdYKNHuf7oaQXEGhPLc/9PYyuwSRt5kpSsBmMhL5nZ2wuBqlimfyBvG
	 GDbaiGkcMy3ILmno2oKRtJuLWJrOoYQnb22wSHy/BUCv9VQkfRY57vPyIkfEhd8rpr
	 qJ/CHpZECW4YXZVwUeorlBV3NY+DE2HZ+OBusB+I5ruaoqO8FSKXmrf9I2t4HSrJbm
	 7ESuu+9W3XU4Q==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-mips@vger.kernel.org
Cc: kvm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] KVM: MIPS/VZ: Refuse to run a guest whose FPU cannot be hidden
Date: Wed, 23 Dec 2026 18:30:17 +0100
Message-ID: <20261223173017.3874-1-kaloz@kernel.org>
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
clears it. Unless the VMM enabled KVM_CAP_MIPS_FPU, the GSFC handler
strips Status.CU1, so the guest takes Coprocessor Unusable on its first
FPU access and hangs.

Fail KVM_RUN with -EINVAL and a message before guest entry. The check
reads Config1.FP back from hardware, so it only fires on cores that keep
the bit set.

Fixes: c992a4f6a9b0 ("KVM: MIPS: Implement VZ support")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
Changes in v2:
- Do the check in kvm_arch_vcpu_ioctl_run() before guest timing and the
  IN_GUEST_MODE store, instead of in kvm_vz_vcpu_run(): v1 printed from
  inside the guest_state_enter_irqoff() section, where RCU may not be
  watching, and returned with vcpu->mode left at IN_GUEST_MODE (v1
  review). KVM_RUN still fails with -EINVAL and the same message.

Huacai, on such a core this also refuses a guest that never touches the
FPU when the VMM has not enabled KVM_CAP_MIPS_FPU, or cannot because the
host runs with nofpu; that guest ran before. Is refusing it acceptable,
or would you rather limit the check further?

v1: https://lore.kernel.org/r/20261223123830.13763-1-kaloz@kernel.org

 arch/mips/kvm/mips.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index a53abbba43ea..c0236b77769c 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -436,6 +436,19 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 	if (!vcpu->wants_to_run)
 		goto out;
 
+	/*
+	 * Some cores, such as the Octeon III CN7020, keep guest Config1.FP set
+	 * when root clears it, so the guest sees an FPU. Without
+	 * KVM_CAP_MIPS_FPU, Status.CU1 writes are dropped and the guest hangs
+	 * on its first FPU access.
+	 */
+	if (cpu_guest_has_conf1 && !vcpu->arch.fpu_enabled &&
+	    (read_gc0_config1() & MIPS_CONF1_FP)) {
+		pr_err_ratelimited("kvm: guest FPU cannot be hidden, enable KVM_CAP_MIPS_FPU\n");
+		r = -EINVAL;
+		goto out;
+	}
+
 	lose_fpu(1);
 
 	local_irq_disable();

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

