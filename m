Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786758;
	b=WPU0vm5lRPKkjCAwm21qB1HHfHBKz637S7sLF5vOmL5Fx5AGuurrrlj9ixb7Tolpqs37
	 3RmMmUg+CGmclc/Fpi1qifY/cQW8coTvX9t7TwydFTImomZn99TM2FqoYEWGk5k+k6qWA
	 VAGg4vSmJ3PZPR/nVS/rp34Brs1DwDovhrlFdccI4fH43Mpx15BBxOvo7ILEsB2J+0uPT
	 IGqDCi59wRQDH2XC3L+IIFHjiItAqXQyftFvfRHIjV7h2cMWaBv67Ux5CqNi6fAHx5QEn
	 ofLUyQow5lMG45rYr4AtTQYSXK/pqPlSHPLkJVo0lamEmN7ipizy6gd54CSG803+BtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
	b=qxmS2JGtMvURcUxFJ2Wj7S344K/GSq0QNw6UaLZTGa7J4BjW6ibvSgNuPVMoKm2I0VKG
	 7JEc6bZmHZvUQunh3DZEZ/0UHczDuzBkIMRG6dwoQmM1ccwXW/GLV+ebko7z/n/kBiTeH
	 7aHuscetm8ckZRslXsPEvrpKnAkSE5JMi/AmFoVc3iG7XqGsO24D0HpF3F+A9A04kATBi
	 asKtenE25NMhGz3SuyiomUd5rDexpPbaz6M/7VPtKb2aiVmXJl9As++mfl0/sbZ0a/q8b
	 W3xSx53Q9jnrtEN503oazgupFBwteKGTURTMk2OOeAz9KB6YsUWnB8JMpRhKatcOF1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sz/rnDcg";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A76606A683
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A76606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sz/rnDcg
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92489d5040fso2617086d6.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786757; x=1798391557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=Sz/rnDcg2zpalgqmIjTWw6dHpZN3Abps6PoSuVhTl6SZW3tKb6G21hyr950fqLLbDt
         M4WExB6IXJJsOTQiFvEq4GYnxagod09m0ASVZyxY+vRFAbmf4VCdFgbz1S02o+1+ODvm
         eSQ+r400+EezXf62S85NEao6HD98gtJ73Fh0P0C+wG0wcC0wKW8lzrcORTH5kinVb/4o
         GjOlRrtVYfcVaduEBrsIUQ9hdq5xoAewXG50W+QJXSSlaUKt79W1diVuSy7G4lkYtLYi
         mKhwJaPIDqVvwXtHpqPyyfO+MGr4sJDh+iIbwHw7nv3Nfe5NGzocgNmp0IzKjhZ3YNDL
         Tn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786757; x=1798391557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VrbmJ5fcvWScP8W7kEGTTolfgkgOmJQR8uGFRF72L8=;
        b=o0K5TvgqZEYFsrYDJDe4O2QW7gxxFyiI7ppTLqRLqwy9YSuttFoBa/OGrufcLnXiW/
         3oQJNBl7x4kZCrgHZHjmHK60IonW6l1LqYVl+WO4J+gWGMakmVFkm5ebu/HjmRG7O7Lt
         iVid2nSVWK+NAJJMVvftnksr3Ivc5cKNc0vTT/gtIpOgdoBrT8IvYl8N4xw5GrYHsjZR
         bgtO1BVqOh72I14srx+coJPrmyEFmg38fCcJfJw3hFgLdT7iuaDb6vSWYPp5l1UkiMzl
         uD6GrLFpVLi5RU4hnqeOH7EoAI5j4wnOoiEVEekxJAoUZng5MpBr5zanrrP+x3oFzpVq
         nI8Q==
X-Forwarded-Encrypted: i=1; AL+hErHMy0E8g+5Br4UzTIUExITEOJZeucNok34u70FH+SG3mxRv77ZaY5jvzKzsZ8L2XovzJcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQVPTkXSsiRGikGVZKNu8YuCdYBtOHpvtk7PXhPhB50G4eepOd
	aHIUbSBAW7NcSJ8zHH1bMiv3eWfQfeHndSNArs0iTCx0z+kr8JU2FL3V
X-Gm-Gg: AZFdTZdhKHdb2c/u9EM5uhc5NoeQjO4koK2IVh1E3e3B/ViiL80+SfyURPbegy9dPef
	bwRwHZ7s28y4FJNVEwdlp7L5j/T8UslBbmp4Je+1YtvUUvZNiJZ4IEYSE7ikxPuPjjDCxxMEJdx
	9VgQHKbmDSzEvCkTszNm1SL8b48U2OSWzJzlX7EcC/c2evdrDRQpCfg2XANQ5U9YMOA9ceS4Ybp
	4+ISNB7lAM+Cz8s80ukzQsXzHL+yeuK+61+me/0gsxPbGlaUqVllWMHfoFTQwvKe6OxEMPVF7Uj
	5MoH0gpLLqJ23KPEl20C4U4XV3O+85uZe2oITqoGFgXYi2JKZNQrCWWhEofpD3YeYfb5amRy6o8
	pvCz9YbLLPCeK3M7RKgBUdxLVlfZ7oWHW+Q0a23B9jCbKjTcmx92knpurlJR10BZ5PeKHI/IPHQ
	GQndc1ZHZQ+fRQGj9mM2PU/Ap941vzetvcOKxZ8AUdX2wkTme0sJ/wXu70znZ18R8J76LVPCKiJ
	b/lVKC2D0Soq8YDxloJhWfB0YY9JuQkxoDcib8RwUITnp+BKp+saXhv5v/qASx5Zf6imLBMy4Gu
	F1xrtm+vPgrt2pRUnGH0s78dQtzdjZgtM/3Ucx1buiOa62T+21SoCIqTu49k+JbQYU+oL54b+5q
	+zG47imWXekIILj6XkQJ5LLr4iw==
X-Received: by 2002:a05:6214:20e6:b0:924:89b6:4025 with SMTP id 6a1803df08f44-92489b64187mr25392256d6.48.1797786757033;
        Sun, 20 Dec 2026 09:12:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm19464686d6.16.2026.12.20.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] KVM: SVM: Report event vectoring error on NPF
Date: Sun, 20 Dec 2026 20:12:27 +0300
Message-ID: <20261220171229.35156-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

npf_interception() treats any non-zero return from
svm_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest with the pending event still set.  If an NPF with the
reserved-bit flag occurs on an IDT access while vectoring an exception,
KVM re-enters with the event pending, immediately takes the same NPF, and
loops in KVM_RUN without returning to userspace.

Do not shortcut through KVM_FAST_MMIO_BUS when
svm_check_emulate_instruction() returns X86EMUL_UNHANDLEABLE_VECTORING;
instead fall through to kvm_mmu_page_fault().  This lets
handle_mmio_page_fault() resolve stale or zapped MMIO SPTEs first, while
an active MMIO SPTE reaches x86_emulate_instruction(), which prepares
KVM_INTERNAL_ERROR_DELIVERY_EV and returns 0 so KVM exits to userspace.
Keep returning 1 for other non-zero results, including
X86EMUL_RETRY_INSTR for SEV-ES.

Fixes: 01cde4eaaecaf ("KVM: SVM: Add support for expedited writes to the fast MMIO bus")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 2dd05cd6b757..65eff5793220 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -2039,11 +2039,13 @@ static int npf_interception(struct kvm_vcpu *vcpu)
 	 */
 	if ((error_code & PFERR_RSVD_MASK) && !is_guest_mode(vcpu)) {
 		const int emul_type = EMULTYPE_PF | EMULTYPE_NO_DECODE;
+		int r;
 
-		if (svm_check_emulate_instruction(vcpu, emul_type, NULL, 0))
+		r = svm_check_emulate_instruction(vcpu, emul_type, NULL, 0);
+		if (r && r != X86EMUL_UNHANDLEABLE_VECTORING)
 			return 1;
 
-		if (nrips && svm->vmcb->control.next_rip &&
+		if (!r && nrips && svm->vmcb->control.next_rip &&
 		    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 			trace_kvm_fast_mmio(gpa);
 			return kvm_skip_emulated_instruction(vcpu);
-- 
2.43.0

