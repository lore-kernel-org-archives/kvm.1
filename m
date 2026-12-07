Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684090;
	b=ab1aswEQLhP0ZkQGd+DmbqlG6BUCthWK9kn6zKnB17CtLkmLmN8QcjJuOU9CPZD+q6/h
	 joXk52jMmoytdS9pkpYCQoAhfQOBNYtc8lIXcLKQ9dbOBnvMaqBkRXs1RHb1LW3xkinB9
	 lviRsc6xgt8YbxjM0XuxILYE3seLUqBxRoHXAXxbknacBG6Z11E++FLPuhnV9SzRXdSO8
	 7UEtVGl2oAG+pFgaLLdQfSntoFmvk8tMDNu4+OcrWDfwOmCApEn9Z9ASMCQEtA/pvILWs
	 Uv46PtXJwHrjdgLsNzfZO97Qwm+8l0/+Gy2bqiQYRbux1vkPM40HjaSsi29i73jvn1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4ttQsY21SOax5Ieh6wCWcoLX7ixLLbIEj7AVhiMQna0=;
	b=Sy0p5IJWR0QHIEq9z/OOGw5yjJe3kvqM640Sr+294z5d/J/maKsur6VeGbadoQ7EKct1
	 E2ghufw5z3s4S/lwUmb4hpTbEsllFo2K/nrOL5zHv82SUPzpUg/sH0K5J3mskhKCz2dWd
	 /FCJcZV2sts3JbC3VflEOeHA/tFm4CQF+zwWP4kM43oJA7Iitr4FDLEnR+ft/prdtqtON
	 Xk/8hV5uAS820kjQzOzGLa2jBoOH2tdomBiSqG3r5ZY3091IPE7m9TYLHahpxPfrPN4tG
	 7ZHg20kQzdo3x/MD/Dw0v2Y+OmdqbxM9C7E/BOBFII22g8YDktaHOys4YlBT+ar3uqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdKSTGds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66C2606A68A;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdKSTGds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802DD1F0093B;
	Mon,  7 Dec 2026 22:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684089;
	bh=4ttQsY21SOax5Ieh6wCWcoLX7ixLLbIEj7AVhiMQna0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WdKSTGdsWxtf5CHbqZ1xwVhDLUGLyZZ7LXYNGpZgx3q7xU+a0PuG8Z7Hds5AWKAjr
	 sRR9nNCHuf/uiy5THEBR+8P3SA3E3LXWV5Wlp5kshAg7bUhkQRcFNsVLbGQ6YFidlv
	 y6ePYOmyv5lu0P/9tH7ailsx5uXJogJgee/cGKQ4tJzD8TL7DsOXRff36Mv0EfLZOV
	 OqWBJcyNY49sYCbkD81EweLkQ283sM7CP2FugNj5s3Jcc3ellE234eAYD0L1Le47iZ
	 1oynI3TxxBJZAHG9G7nbPROVnXKKBVsPTu1IXxCD5aElUSZ/O6c40Qr1ba7ws9s5BD
	 778ocGN/8uIWA==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v2 3/4] KVM: nSVM: Call svm_update_lbrv() outside nested_vmcb02_prepare_save()
Date: Mon,  7 Dec 2026 22:54:41 +0000
Message-ID: <20261207225442.1954184-4-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207225442.1954184-1-yosry@kernel.org>
References: <20261207225442.1954184-1-yosry@kernel.org>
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

svm_update_lbrv() must be called after both the save and control areas
of vmcb02 are set up as it uses fields from both areas. In the nested
VMRUN path, it is called at the end of nested_vmcb02_prepare_save().
Move it to its only caller, enter_svm_guest_mode(), to make it more
obvious and consistent with svm_set_nested_state().

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 arch/x86/kvm/svm/nested.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index c5a572b58be07..44afa4068e05b 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -821,7 +821,6 @@ static void nested_vmcb02_prepare_save(struct vcpu_svm *svm)
 		svm_copy_lbrs(&vmcb02->save, &vmcb01->save);
 	}
 	vmcb_mark_dirty(vmcb02, VMCB_LBR);
-	svm_update_lbrv(&svm->vcpu);
 }
 
 static inline bool is_evtinj_soft(u32 evtinj)
@@ -1070,6 +1069,7 @@ int enter_svm_guest_mode(struct kvm_vcpu *vcpu, u64 vmcb12_gpa, bool from_vmrun)
 	svm_switch_vmcb(svm, &svm->nested.vmcb02);
 	nested_vmcb02_prepare_control(svm);
 	nested_vmcb02_prepare_save(svm);
+	svm_update_lbrv(vcpu);
 
 	ret = nested_svm_load_cr3(&svm->vcpu, svm->nested.save.cr3,
 				  nested_npt_enabled(svm), from_vmrun);
-- 
2.56.1.987.g2ec0ab4260-goog

