Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.207.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221313;
	b=HSsdYIWeddi3qPuohc3OnkM9m84cedgbe9HSk9jlzw0KjTfU/U/55yO+oHSpxIIdfggM
	 Ubl40hnBQU9bNs/TE6jiK5GxnRpUs1U81oj5vz/vaDyORJwQjh9k8b6DQPXl4xW0Knfrv
	 dKoGnyhginIzox7SHIaVRBSvZOw8RMlCHlNTxppMFEcH1tcVSp8dd3Y76GiTxavOa1KN7
	 tPQ0A26T1PIZYSi4CN4FuVrrErC4+dJ2mTEDhkSIfxp5SyEKkUW/uUsS7DLda65B39a5E
	 VQUwZNdVFFiR9qDrMnkCMhiGZBCWhojrl9a2Uh7+9xLBweyiXZ0Sh2xffE4v65XKIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=m0oKOvdng2xMRR+HcMXONWG9oGPRPyfbtVYL1xKZFzg=;
	b=dmHUyZuosLyA4dxnMz6x513MPXg4/eWpxKYCGQXgvz+ImWgTMvXyh+oL3OBUqe6KnYLQ
	 8HePyaSPFzFVHzvNQyLHkHXy1M+89jgBjawEd2+fp2AvCUarJkQ3ViiVzGL4StWs3vB6h
	 NlajDJnZGBZWcHmkYnlYleZzRhj4zIZtyMQFqNSnSV9yZfAPvF0vBcgX/z5d5m5UWe2k1
	 FeWh9JsN/Yuo2cJmSPfPmF3UEs34lvZeR+C72QYQjIFpfYilEWjtql8z6bnsfseetyNfX
	 aetiuv5mQHz1fQeHlsGNATe3zxm5K07LAR9UXGoeul3xGZuaGhbCiK2Ae/PYLJ8EfRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andreas-ziegler.de;
	spf=pass smtp.mailfrom=andreas-ziegler.de;
	dkim=pass header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=bFjnA8HK;
	arc=none smtp.remote-ip=213.95.207.39
Received: from l5m.de (l5m.de [213.95.207.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BE2606A329;
	Mon, 14 Dec 2026 04:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BE2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andreas-ziegler.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=andreas-ziegler.de header.i=@andreas-ziegler.de header.a=rsa-sha256 header.s=default header.b=bFjnA8HK
Received: from localhost (localhost [127.0.0.1])
	by l5m.de (Postfix) with ESMTP id 8BD6E10F940;
	Mon, 14 Dec 2026 05:08:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	andreas-ziegler.de; h=content-transfer-encoding:mime-version
	:references:in-reply-to:x-mailer:message-id:date:date:subject
	:subject:from:from:received:received; s=default; t=1797221303;
	 bh=PUj9CuR6obn21bNmn9bCLQ+znWO61UOO+8k8CDlzVKc=; b=bFjnA8HKW1Wa
	WnUNVZJ7lLZlSB1YncAbiWC9UikcvhGtkKfAfzUGporypR+PLez9aqDY7rdDpIXi
	+o2Qa5ir8mNcnnxofydMiqQvqPlF2EuJGFxvJrR5vge0rdsvi5AJah2oOMTgSJP9
	Ceja7pHUEKzNXGF6bmLohfpk09MOOoQ=
X-Virus-Scanned: Debian amavis at l5m.de
Received: from l5m.de ([127.0.0.1])
 by localhost (l5m.de [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1TXJRVoTnGM2; Mon, 14 Dec 2026 05:08:23 +0100 (CET)
Received: from andreas-6a (unknown [IPv6:2001:9e8:3347:a800:fcb:4bf1:dc6c:67eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by l5m.de (Postfix) with ESMTPSA id C3DDA10F94A;
	Mon, 14 Dec 2026 05:08:22 +0100 (CET)
From: Andreas Ziegler <dev@andreas-ziegler.de>
To: stable@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Subject: [PATCH 6.6 3/5] KVM: x86: Introduce helper to check if vector is set in Hyper-V SynIC
Date: Mon, 14 Dec 2026 05:08:03 +0100
Message-ID: <37c7fa06de619e3cc245e83cd415a1201c606bca.1797220776.git.dev@andreas-ziegler.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797220776.git.dev@andreas-ziegler.de>
References: <cover.1797220776.git.dev@andreas-ziegler.de>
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

From: Vitaly Kuznetsov <vkuznets@redhat.com>

commit 0659262a2625ca3e4061796cd4f4935091220056 upstream.

As a preparation to making Hyper-V emulation optional, create a dedicated
kvm_hv_synic_has_vector() helper to avoid extra ifdefs in lapic.c.

No functional change intended.

Reviewed-by: Maxim Levitsky <mlevitsk@redhat.com>
Tested-by: Jeremi Piotrowski <jpiotrowski@linux.microsoft.com>
Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
Link: https://lore.kernel.org/r/20231205103630.1391318-6-vkuznets@redhat.com
Signed-off-by: Sean Christopherson <seanjc@google.com>
Signed-off-by: Andreas Ziegler <dev@andreas-ziegler.de>
---
 arch/x86/kvm/hyperv.h | 5 +++++
 arch/x86/kvm/lapic.c  | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index bfc21afa7..d027b0f93 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -107,6 +107,11 @@ int kvm_hv_synic_set_irq(struct kvm *kvm, u32 vcpu_id, u32 sint);
 void kvm_hv_synic_send_eoi(struct kvm_vcpu *vcpu, int vector);
 int kvm_hv_activate_synic(struct kvm_vcpu *vcpu, bool dont_zero_synic_pages);
 
+static inline bool kvm_hv_synic_has_vector(struct kvm_vcpu *vcpu, int vector)
+{
+	return to_hv_vcpu(vcpu) && test_bit(vector, to_hv_synic(vcpu)->vec_bitmap);
+}
+
 static inline bool kvm_hv_synic_auto_eoi_set(struct kvm_vcpu *vcpu, int vector)
 {
 	return to_hv_vcpu(vcpu) &&
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index 7ada27bc7..a8532a799 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -1489,8 +1489,7 @@ static int apic_set_eoi(struct kvm_lapic *apic)
 	apic_clear_isr(vector, apic);
 	apic_update_ppr(apic);
 
-	if (to_hv_vcpu(apic->vcpu) &&
-	    test_bit(vector, to_hv_synic(apic->vcpu)->vec_bitmap))
+	if (kvm_hv_synic_has_vector(apic->vcpu, vector))
 		kvm_hv_synic_send_eoi(apic->vcpu, vector);
 
 	kvm_ioapic_send_eoi(apic, vector);
-- 
2.56.1

