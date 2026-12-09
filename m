Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777949;
	b=2QAMdPNoLRRq7hh0LBUK4HlII7wXNdODUuN7KGhy+tv5GGOcSI1HgHWFeQ4ShyW9P9o2
	 Bn8ixmWiq0zR5u04LH5uZXf2P7mdh8OO3k5vGMbflyFRaNpGjacUduFNwt7n1viiYutrt
	 t7+IbgzKCDgFuxz7KezXYWCWjuu0atVkebFN/h2NlIQSYfd+D56oKCHbF4EhJjntqLvfp
	 BljMu9B/5FZAQ6ZisNnlv0QydycDd6kxW89svNDOx+TTB/xpYwCsdNyUaGysByXBXUnB1
	 KhI7UeSrO4tBk2CHX8+PfjeidVcfVcWXvIBrd/Ac4QlC36Lu89TGm5UCKSmP/5yV00Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mVZ6phTBvouxFPttDR55Q2qdPcpXgL5F1hRTnYBVcac=;
	b=UbCM8KLETctDCkWqPzqbiRuS/lTMwcpoiqJ3ExO0R7NckM2ioiWgrwUzmV0kjX1ELWFy
	 LGsIzu9oh7kw0t5ba7x+mBFcd5TzEmO+yGhyVKGfxdzvx8Qpf8rfxam2TF9Jkx1b+C/E0
	 2eLUUCLMKSmlxX3n+H+iDwbFl8kKJLtE3FqD8XFk2eAj+D4warfFr5qnABSnPkkVkX0Uo
	 cUpUjS3kBhsWTvOX2sIeAkGaGiRPWirunx1DQiO7jSf1B6PcFj5V3xjgPJOHikhyizF0U
	 qbNnZZ0BUUNP7W1HZNfIh4WAf6pmFQCsEzxF680DXWxgyv2Q0tAoXVWyUPxPgYnIoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHBY9WoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE07F606A32D;
	Wed,  9 Dec 2026 00:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHBY9WoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68721F00A07;
	Wed,  9 Dec 2026 00:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777949;
	bh=mVZ6phTBvouxFPttDR55Q2qdPcpXgL5F1hRTnYBVcac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHBY9WoRyWSpdsHT++S6lzAdfQBkLuyL0alD79k0OiEj/gd2g6jVulE/tW7NwHmwD
	 X6Ihi0KRgcIcpzTC+J79ls4pc9CzJMfvOVYOH2PK+ddRt6XktZCmNlJIQ1pmdpBmyj
	 jSxlbZwTY2J0XZNeOylqygOBvg+0LNObvH+NQkKHFspbWw1mYuXuJCxoBKYxqOYZzv
	 fVbzp7n/LITG9UJ9qXJjSnIiT7AgV3E2xwhFU1udPztrNWWyRI1yVzPyy+vgvvVGG9
	 nCT+7Z8E9e2SlQFU5x7gHdkaBdpmGPqwsO1fcv2D4jFAFtaF/n64+VUyo7111rDz11
	 JJTtdfdT5FrbQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully leaving nested
Date: Wed,  9 Dec 2026 00:58:36 +0000
Message-ID: <20261209005902.2515312-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

KVM flushes the TLB on nested VM-Enter and nested VM-Exit, but not when
forcefully leaving nested. In this case, L2 TLB entries can leak into
L1. Flush the TLB after forcefully exiting L2, similar to nested
VM-Exits.

Note that vmx_leave_nested() handles this correctly, as it reuses
nested_vmx_vmexit(), which handles the necessary TLB flushes on an L2 ->
L1 transition.

Fixes: c513f484c558 ("KVM: nSVM: leave guest mode when clearing EFER.SVME")
Cc: stable@vger.kernel.org
Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec82419..210c7da3a2da1 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -1546,6 +1546,8 @@ void svm_leave_nested(struct kvm_vcpu *vcpu)
 
 		svm_switch_vmcb(svm, &svm->vmcb01);
 
+		nested_svm_transition_tlb_flush(vcpu);
+
 		vmcb_mark_all_dirty(svm->vmcb);
 
 		svm_set_gif(svm, true);
-- 
2.56.1.987.g2ec0ab4260-goog

