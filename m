Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627607;
	b=WjCUHxOPqVRLGC3/5UlSTNetFx5Ss1m0MNdUG3H9vtBJ6y5V+0V1EG4CpL5zxnwZLhN4
	 xBiWSjhYVeycJwq2ktgcTMxF2OIcMkKit1G2+/2Fpaevj7+qTmDbr/pgNVEGjrvpcjddz
	 x+hLJXDHlz7PGN5djkiPffRK329jyHvLjVpIyo1ZNGUng+EaBpWs8emYUkr9/3JA0TOfY
	 hXc/vxPrGVfmXB3e9dvcViZWMIhd3gjim7Fa7+bmJ5RYlJ4GOiI/pgP2bEbtWLVd3dO85
	 vrE2k+yQGCul03gPFbU807IZljvk38tbLfJsiHE6YgIV3puJc0si0cN2KvjcBhS+3dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/0Fw8yXLV8FcaPaBS8Wyul6m4UHvNZK01qiqj6ylLwg=;
	b=IZoXVmcEnw6ykcpwS+yTyeoQaZhKcueHZrBS1y10HMb1s3Rq0nI+Gb/ND+e+iDqdiKS0
	 AbX4/ebT+HuxwtlTOI4QEJHoa90A5ExIejfbV4qrP2cj+mdr4A8Ad0/fU+YfDnjIoMroi
	 1zy9oZ7IZ4WoVwZUTlmuOq/ilgSanKKLk1Sfcea0IrShaCaxXyYDfG4sLuImW9yIrG8u5
	 c17Q296c0yVj+ccEw7divTQxNBJXb3o3JtHG6Do+7aPQ3r9BCOK6HX/pPcEcwEodyLRTD
	 QLnC+xMr7KB3bINtT3JJC3yHqAy0tZgUtgUeTSX3Cip30d+DtNwmhLYiaVGD0kfTYDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DF+twgLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF0D606A332;
	Fri, 18 Dec 2026 21:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DF+twgLb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627607;
	b=0yjA4HEbF5kr8iYXonwezRbQsDJeByF7kWQu0G/2R3Ao8s6oI348DcRzcBbMFi5uUcdm
	 /8VQ9MIR6RbcsCA/PTaxJc43PaypCGsYiBfcf3gmPjlgP3NDAhIZlG4hDtsZdohApne5f
	 CsXX5MuAjAcHX/W0QDAGs3gfgap3ykoi43sKlGZ/rIN5AiTxDKrQ5HmM8DpvkFUJ55HEn
	 u2RKxklY6u6CZml7PksIfS8565uy+J9s4vgl2/k8Am8ncMYWsaCEH/sbTPg7zacvOElQi
	 UrXhIE1np/nP8IPnzzLuaZNuEjHtwppiVdALn2sQXMbgEvmOYPdyWl2EWjiTgSNmvFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627607;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/0Fw8yXLV8FcaPaBS8Wyul6m4UHvNZK01qiqj6ylLwg=;
	b=CVgkDLryVKEkI8mQ5mV9P1gR4wuooxIQw5p/WR4gR/U7Igbq6DO6wZZszrgM5y+17A53
	 fHyx6nFQWui+d+aniS8zWTT9LJzE0ESjm909rgrM769QO2T09WzwYFjg+UC1a22DR9L++
	 hpDAIoqnoVwzs6TugQ3LeOfdTk9ws6uQ0l+p+kKiJ+O9TMeJnYGXipDdrFvmI3mSThRcA
	 W7C2VNrY88VYIkWTtpyp/qS1aS0P4ZlMr5G6Iw0Z1op5i6UkKjO/5+IU5T3uz6LwVj1Xq
	 tJUjJJxzth4/knDgGxC6yn28zZbrnMmqll86j2WXjdQl7SwcsULXnsbUJ6jo9+gr1Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88E461F000DC;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627607;
	bh=/0Fw8yXLV8FcaPaBS8Wyul6m4UHvNZK01qiqj6ylLwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DF+twgLbk23EdlP7Ybw/XudyOVhWZ++mUK2nj1mFSkka94qtiFaXFVHPiJBi1okZE
	 J58JDptr6NN1kVB6hUOBaCWMU1crl4L+OrY+GOK8UtAVtZ7WXhXsQIGscYYXXxRga0
	 2lO5Xetf16521QeGu6lTmXnPpCQ1yd+sM3nGQGmoik9ZQnZGiIYvo3Hm4COdhRAqaZ
	 QtlRZAbuxt0nEVqYrBU/yXrh4zTiSn6f3fE/d09gkCo3vCNUTKx8tsrrb3WZm2gjqJ
	 ndYTL2uxqJvT91tRFIHOu5l+WMT751W7QCkoyr4AAz+bfNb7leTso4osc2VfmKZB8g
	 RtB1rTTnwxLkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14078554DC;
	Fri, 18 Dec 2026 21:00:06 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Fri, 18 Dec 2026 23:00:04 +0200
Subject: [PATCH v3 2/3] KVM: x86: Handle TSC deadline writes in the
 fastpath only if advertised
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
Message-Id: <20261218-kvm-msr-filter-fastpath-v3-2-6ad3cd764325@ahmedabdelfattah.dev>
References: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
In-Reply-To: <20261218-kvm-msr-filter-fastpath-v3-0-6ad3cd764325@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Alexander Graf <graf@amazon.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko Bot <sashiko-bot@kernel.org>, 
 Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627604; l=1446;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=z3Yl1nKLHIek7Mvn6DOuocSACFhco602jCTH+iBShKw=;
 b=fRLz9jukYTVspe1hvsf+1n1jkm+Iwxp7sVMYbV4ILWGfcZDM1ICs1YZqlrfbuALUo6J2I6WNB
 1M5dLw8aX1TDGyE8A+GcRWCRlKZVQqKmOm+Mz9lt4/bpzq6e3JCJarC
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Bail from the WRMSR fastpath on a write to MSR_IA32_TSC_DEADLINE if TSC
deadline mode isn't advertised to the guest.  KVM allows the local APIC
timer to be in TSC deadline mode only if the mode is advertised, and
kvm_set_lapic_tscdeadline_msr() drops the write in any other mode, so
there is nothing for the fastpath to speed up.

The fastpath doesn't consult the userspace MSR filter, whereas the full
WRMSR path does.  A filter that denies writes to MSR_IA32_TSC_DEADLINE,
e.g. so that the guest gets a #GP for an MSR that isn't advertised to
it, is thus ignored for a write that is handled in the fastpath.

Fixes: 1a155254ff93 ("KVM: x86: Introduce MSR filtering")
Reported-by: Sashiko Bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-277968@kernel.org
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/msrs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/kvm/msrs.c b/arch/x86/kvm/msrs.c
index ab5307682c4f..d11bb8c235d4 100644
--- a/arch/x86/kvm/msrs.c
+++ b/arch/x86/kvm/msrs.c
@@ -938,6 +938,9 @@ static fastpath_t __handle_fastpath_wrmsr(struct kvm_vcpu *vcpu, u32 msr, u64 da
 			return EXIT_FASTPATH_NONE;
 		break;
 	case MSR_IA32_TSC_DEADLINE:
+		if (!guest_cpu_cap_has(vcpu, X86_FEATURE_TSC_DEADLINE_TIMER))
+			return EXIT_FASTPATH_NONE;
+
 		kvm_set_lapic_tscdeadline_msr(vcpu, data);
 		break;
 	default:

-- 
2.55.0


