Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000728;
	b=R1a0Wa3iovOtL4AxKhPlYPdQnn7On/QpBAZVQxp054IS+P3lqfNitzFzuWrHjnixdx6d
	 TgG84XC8jiv7rSdZruKHAaKBUadKVQk4Lq5e62LfdWwXmpfIr4MEJcjott8/EI8lmFa3z
	 ylLy4OUNyjzAeEcpRdZNM1VxncGsvSihpYfWCJ9sZK/k4QJVEUd2H6/6LUVqPA6dprIks
	 y1bZLLLlVbF4TTcDMBj9K+mzkP7Y+Q9/YgkDKeNLHZgSPihCT6KncHd3eFb9ljq7xICuO
	 7y1TYQ+t/UtDSIhOf/EocntolJyImhA4iJeu9E2jJONEkf+8vC2CWk/gaw4+J2y/hYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YzgMuDCSNMmmi2s5TC7Q0x/iFMj2dvEWPTLOP1pFnq4=;
	b=ZZOtG7e0XUrGe+TeyQfp6ZI6MsfgZOLrmyLCGoEpvcTOHNkqfHPTEaV7zamiy+Q2gO5K
	 rkQJplgmAijoQsM0sHBmcpcRX0Eb676NAdLWyfAuFsKdhCoe3qI7FtYne6SLAY4lP5Dr6
	 BHN2rzXZtA53Qex6gkqUUVdpp9p6dee8HHlrR04r+iq+Lk4xxiPGHXff1M3uIHN+Z4Jdu
	 9fxoOgoMWywEUsFiWbetxKwq/N9MfKVKbzKbh5cR944fQCHLFAINMt+cfUbJ4zeurP+oL
	 7LfjqC5TuZmsl/zFgmygBxuY+1B9JNHqiiJElFq0P9ljvnVNp75oEhwmtQRubappGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YQAdqbE0;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FC5606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dingelish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YQAdqbE0
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso2043119c88.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 20:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798000726; x=1798605526; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YzgMuDCSNMmmi2s5TC7Q0x/iFMj2dvEWPTLOP1pFnq4=;
        b=YQAdqbE0sQ0ofeddJtGN+P8eu1PL35VoYRlQDluRj/x4dPSbXW2rp8DMSueJgpOFnM
         nZD+f0qi7ABm44boCmQVfEZu8Y5KgQW1q9+l93Nyhnubb0TBoIwY7iHD4JVUAtBUl6JO
         ML8ojRVV0LIhNzAhwHz8oJuIzfjVO9m7gcsjt2POT9LvB+4RwidJWfl6J15SnQwhmv30
         +drVQgOPb1Bfo4XCBafc3PVJLRfbEplBzTaUtlCwHx7AZquCp43Gy06jCL110jlYQaMg
         79upnyXvCCMSRepGBJE5IRzP8prQtVjYM2Je679W3/0a4tXXMVoIUsP0xLxF3xoRWxJe
         VtvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000726; x=1798605526;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YzgMuDCSNMmmi2s5TC7Q0x/iFMj2dvEWPTLOP1pFnq4=;
        b=b/Q2R1EgK//WrwQt15Ft/cTWG9uvCJF/3t+NQ5+K7SsW9zaunIKWqnMsiUyfZZpbhn
         5PjvbEb4u4QJIva/Vze5LCUHtbQW7P1vQveUU8JYk698YwtHWVPZo4SUcn+LSq34g188
         y6Z6GnO5I1r3jOEbnBihV3DO8b+jndWPXZdhlw0NsRcPF9O8DVFT2nlUqeV7NQg2UjFd
         wp2ldgwrURo4OdG35SeQQjCC3d7eXFnUqB9qDRoWxi5YSJ3LjaZizknaateox07Pw5hg
         7g1LmVLtehn8zq3WOxaODauRL9UfJtjmjyxxTrKaDURn+95fpimxzTA1w0iPTlv7MnuK
         sclQ==
X-Gm-Message-State: AB4q+uFGuJs2SFQxwPX4fJ2VlcWUDyo6fMKucfyGNI41hWQTX1cvpgaW
	Xzmkt+XeamvZ5HoFbWawu2rFxRsHhf3mefKAdFvMjzjROOF+9/IWbCtNpd8olQy/enwS63dn1zc
	+ShiddLcarruEg3NtgQ==
X-Received: from dlgs14-n1.prod.google.com ([2002:a05:701a:cc4e:10b0:1c1:6eab:c81b])
 (user=dingelish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr3724474c88.25.1798000726212;
 Tue, 22 Dec 2026 20:38:46 -0800 (PST)
Date: Tue, 22 Dec 2026 20:38:27 -0800
In-Reply-To: <20261223043827.2150645-1-dingelish@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223043827.2150645-1-dingelish@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223043827.2150645-5-dingelish@google.com>
Subject: [PATCH 4/4] i386/sev: Implement usable_phys_bits() for SEV guests
From: Yu Ding <dingelish@google.com>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sergio Lopez <slp@redhat.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Marcelo Tosatti <mtosatti@redhat.com>, 
	Zhao Liu <zhao1.liu@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Michael Roth <michael.roth@amd.com>, 
	Yu Ding <dingelish@google.com>, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"

For SEV, SEV-ES and SEV-SNP guests, the C-bit position (CPUID 0x8000001F
EBX[5:0]) is an encryption attribute in the guest page tables rather
than an address bit, and the guest physical address width is reduced by
reduced-phys-bits (EBX[11:6]).

On a 52-bit EPYC host with cbitpos=51, microvm currently places the
64-bit PCIe MMIO window at [0xc000000000000, 0xfffffffffffff], and set
bit 51 in every 64-bit BAR. The Linux SEV guest removes the C-bit from
physical_mask in sme_enable(), so it cannot express these BAR addresses
in its page tables, the accesses never reach the device, and modern
virtio-pci devices fail to probe with "device uses modern interface but
does not have VIRTIO_F_VERSION_1" (-EINVAL).

Implement usable_phys_bits() for SevCommonState, which covers both
sev-guest (SEV and SEV-ES) and sev-snp-guest, returning MIN(phys_bits -
reduced_phys_bits, cbitpos). sev_common_kvm_init() validates both values
during accelerator setup, before microvm creates its PCIe host bridge.

Fixes: 8c2d9f9a38aa ("microvm/pcie: add 64bit mmio window")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yu Ding <dingelish@google.com>
---
 target/i386/sev.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..12926be94a 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2871,13 +2871,37 @@ static void sev_common_set_debug_swap(Object *obj, bool value, Error **errp)
     sev_set_feature(SEV_COMMON(obj), SVM_SEV_FEAT_DEBUG_SWAP, value);
 }
 
+static uint32_t sev_common_usable_phys_bits(X86ConfidentialGuest *cg,
+                                            CPUState *cs)
+{
+    SevCommonState *sev_common = SEV_COMMON(cg);
+    uint32_t bits = X86_CPU(cs)->phys_bits;
+
+    /*
+     * The guest physical address width is reduced by reduced-phys-bits
+     * (CPUID 0x8000001F EBX[11:6]), and the C-bit (EBX[5:0]) is an
+     * encryption attribute rather than an address bit, so usable GPAs must
+     * stay below it.
+     */
+    if (bits > sev_common->reduced_phys_bits) {
+        bits -= sev_common->reduced_phys_bits;
+    }
+    if (sev_common->cbitpos) {
+        bits = MIN(bits, sev_common->cbitpos);
+    }
+
+    return bits;
+}
+
 static void
 sev_common_class_init(ObjectClass *oc, const void *data)
 {
     ConfidentialGuestSupportClass *klass = CONFIDENTIAL_GUEST_SUPPORT_CLASS(oc);
+    X86ConfidentialGuestClass *x86_klass = X86_CONFIDENTIAL_GUEST_CLASS(oc);
     ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     klass->kvm_init = sev_common_kvm_init;
+    x86_klass->usable_phys_bits = sev_common_usable_phys_bits;
     /*
      * the exit phase makes sure sev handles reset after all legacy resets
      * have taken place (in the hold phase) and IGVM has also properly
-- 
2.98.0.rc2.307.g244b56dba8-goog

