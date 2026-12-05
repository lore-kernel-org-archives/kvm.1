Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433077;
	b=P05TL2cNK56EyGgu69MHIGkWqJM6M6XcZ9FJOqMO3plmJcAyTzQsf5of/BipV2LPWe7z
	 fYcnWmWVO0GbGXIs36VfJHHOMlPCWY+/CJ8RWiWfZvPAmXkJ1pL+3if3Ad8nhBH3foc6f
	 EirRddCPaJqnjmjXK/ERqhk+2bBfHILpWFw6UjQUAT9GE9hXCFMPLVC5zYyEsbOkSw/XA
	 Jr+GoUwuGlXILhxKAMMIcKpjPAI8P+6dVJFtM+GNUxy5zlxZxMM4ZdNpbWuwA6L+LAgpc
	 k+uQLZZ9LrmQ/1wYHhpwHaKbehWq3P4G3+3brbHzIdyUkwRWZx/9snd/9rbEPlBSRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hmf1PZFkJvHtrkyr90G6AopcYUsc93tjhSR2k8w0RHI=;
	b=Bg4D30Pn9dkxr476xnpA7NoEX7N8l9h4kjWLBjMHEmgKhB5QrefT2mE2iH1mm1wR6441
	 jrFzILISMKIzycfHJBnvTHy1k8Blc+3+TgOjjrMxadGQbuDt61OsZ20s7k7R51aAZBg4P
	 g9PJPyI27isGswKFb37mNxCq28TQet3sv7hgVOmIn1Tdz9bkso+NH0OzhmPd/HFCBU7WI
	 ZXJ1xcK20QI0YqkFpdJtuhai+euOXgvwaP3fJqmwGh2Go1GtSIHCCGKTKgT8iG/6g2BDc
	 ibbLZunQxSQw2ZEzfk+TXfPyda2ZxWZVGK+51kxaT3zEzgPFgWvHTX6W8UMmsI8dz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="own/X2bY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD50E606A686;
	Sat,  5 Dec 2026 01:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=own/X2bY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FCA51F00A10;
	Sat,  5 Dec 2026 01:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796433077;
	bh=Hmf1PZFkJvHtrkyr90G6AopcYUsc93tjhSR2k8w0RHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=own/X2bYvpjALfpm1EaEmE1LVwAaqpk+aYqlnRARTJnwRlihoMNhZ09q4vhgs4v2T
	 jfUneSVtNLz/DVODqhAnADjZwYGEQriCzFij/6+I7fAUDI5IVgspHG1SK1u5MrNaR8
	 jE+cBRbSGYpcxwhmphwBMYO+YMAYrGKaiUINlxcMft/1hY+Hv10vx+xXJuA2finTF1
	 JVq+vgxmk5+iq45FiPBMmNt6+AK5ww95lDEeaaMgkOYhKGVyDiPvYNfI1VG9HkR7og
	 1eHscFah61OzIKZ4d3M1GBnu2kD1zwLYkgg/nuHDVutdjVHOpR9EETk24F4OO+08Ry
	 Eicf6Ujhd0DNg==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 3/3] KVM: nSVM: Explicitly initialize misc_ctl2 in vmcb02
Date: Sat,  5 Dec 2026 01:11:07 +0000
Message-ID: <20261205011107.2050815-4-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261205011107.2050815-1-yosry@kernel.org>
References: <20261205011107.2050815-1-yosry@kernel.org>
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

misc_ctl2 is currently not fully initialized on nested VMRUN when
preparing vmcb02. nested_vmcb02_prepare_control() sets
ENABLE_V_VMLOAD_VMSAVE if L1 enables VLS (and is allowed to), but it
never clears the bit. Instead, it relies on
nested_vmcb02_recalc_intercepts() setting VMSAVE/VMLOAD intercepts
otherwise, which renders enabling VLS ineffective.

The only other bit that KVM ever sets is ENABLE_V_LBR, and it relies on
svm_update_lbrv() to explicitly set it or clear it after vmcb02 is set
up.

Explicitly clear misc_ctl2 when preparing vmcb02 for better hygiene, and
to harden against accidentally leaving bits set across different nested
VMRUNs when they shouldn't be.

Suggested-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 44afa4068e05b..c4ac245a49cf8 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -990,7 +990,7 @@ static void nested_vmcb02_prepare_control(struct vcpu_svm *svm)
 	}
 
 	/* SVM_MISC2_ENABLE_V_LBR is controlled by svm_update_lbrv() */
-
+	vmcb02->control.misc_ctl2 = 0;
 	if (!nested_vmcb_needs_vls_intercept(svm))
 		vmcb02->control.misc_ctl2 |= SVM_MISC2_ENABLE_V_VMLOAD_VMSAVE;
 
-- 
2.56.1.987.g2ec0ab4260-goog

