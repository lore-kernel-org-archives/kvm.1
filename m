Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857493;
	b=JcDToyj10XAK6UtQWhk7OgqNT5HynKL2EWs/iOiL3/BVMhYXnspsH96YZG+ZV9lpVOAq
	 TkOu27AXMLtzPL63LCpeLUSDAO9WBmt2cOcYbAgTFdPDfuuMgDngTn7lWxwG3VKATnZDY
	 Cm1nC9gHUFR6CrijTe9/3P+1IlvpBBYDqXJIg2Y4MklYRowav4g8n4HGQgGj4JzEULXhq
	 GCeJnALGBzoLqGv4CAXWOs84hg3XPjar3mmxkAp8OvMgaP6z6UTOM4aWxG+G3OpTaWYTt
	 zSe29QtyAHhqZ3rY1AIUOrnqCT36wai9wiWZWq12cfaxQcxKuVMtjbY59obutivGwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IpAvWOZxvxMrDv6k4fgBLRiE+0THXi0xpGBzeaPmXrs=;
	b=tKsmwt8pjtcwwoWMjkybG5Yu9OTRD3YfEocbKKQPZ36s8+lqkilgMEHuetU69yx6gg1+
	 WF3WJC7XoD8iHDQgc8vMIPKAB1E4F7gB+MVG41CC5DtmfOv2pdlpB7gYqpz0u9EJMItuO
	 yB66aCP9QB1HxekiwISDTKTD0F3dhKOOcH2hgWHdvRFYY7TkRNBOmr+1ECJXVCJZRHIyd
	 /e/0hlzhluQC1I/jga0319eY0hCAm5gjz6oucNUyK6c6z97gYKptf6mUiGiWWREYKSe5d
	 YTW3ead55pTVYq3BCfud4PnPuRgDR8d33qCsyXQ2gj8m62LUdkYrpNxYMS9bk0jzzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFQdD6E;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D81606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 23:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmattson.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFQdD6E
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1374544a91.2
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 15:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796857492; x=1797462292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpAvWOZxvxMrDv6k4fgBLRiE+0THXi0xpGBzeaPmXrs=;
        b=YiFQdD6EAqFMIRLU4LBXggyGqhaagU70bOfbu7CIcqGbgkBKmED3mgXyQkOTlBc52/
         o0y36lKM3CKfjyYBel3UbkxuUMS2JIutWkQiPmN15NZGSU+GoNJ9l6UotLUDCMi7pdKa
         vTXQAkM0SJbkHVow9M3gkXzABtxe1qqlMKrl7ST2em/jid6pS3S4TSDV6teB3TPQRH2A
         fEvjtrNjbpYMJ2wK5lOkRHscUICQWLggdrKRZV61NEPGdvFsZsxj0qY2m5Eb0uDR/M4v
         yppyxHstDIQ7Qwrh7l9NW1pZAQa+Rzoe6es+SZvTmJHmToGfQ714ZZplgrOsooJwHwOg
         4SPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857492; x=1797462292;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IpAvWOZxvxMrDv6k4fgBLRiE+0THXi0xpGBzeaPmXrs=;
        b=sQ92ZwzzTjo21H+2rI6v4Zbj+rbijGM2hCby3lpiBxMFkN+4HYh2D+Lr4OKahjXTL4
         a/vM0jSSr/qp+/5aO+7WbrDCbpg15aeQQc0QwMvCoCMgVGzGlmcv/482+bSAX/xEhoX9
         L3r89w0v5wzRYgxxO9Fzr/JzNA0setptWjWoNF/FMR/inx4+DMjIZaGFf8e9tE0vIQeP
         BGx5qYVg8jqx9ItRkBIBHFNQ2VqQWQsb8kNPl/PFAjaC1UbDQVrZtKBWmfaWgnHX2TGX
         cAZcmFSNpNzTt3tGK2ryTLzd+LeHvhWsmJLvjUKsutY9v4+WiPqt0Y6qx/DZws28WLVo
         rkmw==
X-Forwarded-Encrypted: i=1; AL+hErG2Rq4XmyAT0QiA9x96bz0Uh4OBiMdX9pJFId0Cy5t+D3+XXFLDKb8h/JrBiHHyFgTVKfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn0nZi1w5BC/BTvONNySC3WRYRm0YVzaJnoW0SboGasQ5R7HKm
	NLc7qx4967zkhY187u/KaqoG00k1YECeK6pEgRx5UlbOPXWw5NJH1ol4deKbqTDD5NOPCalf3dU
	utnb+PcTlZcbC/w==
X-Received: from plri18.prod.google.com ([2002:a17:903:32d2:b0:2f3:ab95:5ec0])
 (user=jmattson job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f64d:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f42c3f6a7fmr38314265ad.20.1796857492287;
 Wed, 09 Dec 2026 15:04:52 -0800 (PST)
Date: Wed,  9 Dec 2026 15:04:49 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209230449.4123671-1-jmattson@google.com>
Subject: [PATCH] KVM: x86: Widen nr_reserved_ioapic_pins to u32 to avoid truncation
From: Jim Mattson <jmattson@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Steve Rutherford <srutherford@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jim Mattson <jmattson@google.com>
Content-Type: text/plain; charset="UTF-8"

KVM_CAP_SPLIT_IRQCHIP validates cap->args[0] against KVM_MAX_IRQ_ROUTES
(4096), but struct kvm_arch stores nr_reserved_ioapic_pins as a u8.  Values
from 256 to 4096 silently wrap modulo 256, causing kvm_scan_ioapic_routes()
to miss EOI interceptions for reserved IOAPIC pins.

Widen kvm->arch.nr_reserved_ioapic_pins to u32 to match
kvm_irq_routing_table.nr_rt_entries and KVM_MAX_IRQ_ROUTES, and replace
min_t(u32, ...) with min() in kvm_scan_ioapic_routes().

Fixes: b053b2aef25d ("KVM: x86: Add EOI exit bitmap inference")
Signed-off-by: Jim Mattson <jmattson@google.com>
---
 arch/x86/include/asm/kvm_host.h | 2 +-
 arch/x86/kvm/irq.c              | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/kvm_host.h b/arch/x86/include/asm/kvm_host.h
index 1ee4b127004d..17a58a768723 100644
--- a/arch/x86/include/asm/kvm_host.h
+++ b/arch/x86/include/asm/kvm_host.h
@@ -1271,7 +1271,7 @@ struct kvm_arch {
 	u64 disabled_quirks;
 
 	enum kvm_irqchip_mode irqchip_mode;
-	u8 nr_reserved_ioapic_pins;
+	u32 nr_reserved_ioapic_pins;
 
 	bool disabled_lapic_found;
 
diff --git a/arch/x86/kvm/irq.c b/arch/x86/kvm/irq.c
index 871977288272..988a16cb6301 100644
--- a/arch/x86/kvm/irq.c
+++ b/arch/x86/kvm/irq.c
@@ -392,8 +392,8 @@ void kvm_scan_ioapic_routes(struct kvm_vcpu *vcpu,
 
 	idx = srcu_read_lock(&kvm->irq_srcu);
 	table = srcu_dereference(kvm->irq_routing, &kvm->irq_srcu);
-	nr_ioapic_pins = min_t(u32, table->nr_rt_entries,
-			       kvm->arch.nr_reserved_ioapic_pins);
+	nr_ioapic_pins = min(table->nr_rt_entries,
+			     kvm->arch.nr_reserved_ioapic_pins);
 	for (i = 0; i < nr_ioapic_pins; ++i) {
 		hlist_for_each_entry(entry, &table->map[i], link) {
 			struct kvm_lapic_irq irq;
-- 
2.56.1.987.g2ec0ab4260-goog

