Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063270;
	b=B5VBzLrT4QhVIXXVZ6JnSXpTv3epho9Y12xjgOsfhQqsFM4M2svVcSj+8Yr/D3HezQlM
	 /vISHgCrhWWsgAbXzbYYv2k1ct7/8BNVkjjPwxLOCG3GMHXongm44CwZsx2+0d0TD0gyD
	 YPLis2KiH6run6hj12SPVMX2krftGVYAx7N3hZMCQTkjWF2LKQ9/zu9RqT5rc6cSSOIL2
	 yw9QZUvnQi1r8owuGjUBxEVd2irXsiBEaA+yY2I+R0eJyBgepje9sNPoEUXusmDNE1ixc
	 nsP7U9/9kZ/T3DpgBrBJnOzLk+ojkqzQmwWWpwOtWjzXR80SLofoPg7gWSs3hvmxm6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
	b=FF3v4EEMkzP2E589D+/Xnr562r65vo4n//YEux+oP0l5DPrA4lfu1o5SMl6eYWZXSV6j
	 YMpuvjxnB2sb8QDZeaN5H2FDXxs9V/cMdY0g3QTdmYMtyLu2AKpn0DmufzeFnKpxyHlN0
	 8XPob30yt9tCJbAcSAD9saOWXLuO2og5hQIZnJJcb8/VuV/EGpbnup0NB6vqRQ8/5870v
	 /9M1kGYoyd/E/K6dGeP5yqdwm3m7J59xMsM2cgnexqIZP/LOVM9XvmhLBoOq9N7Ub0RVh
	 aQRFagYcT2oV5y/Zl8TsiVOoh3QkgtQHJOzkCIsQuUuYOP1LWOzarK+XScocWpbLt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7739606A696
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7739606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb1x7lqw
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5608e3fb9f5so26572871cf.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063269; x=1798668069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=Qb1x7lqw1erwMi95V1xBbnY3Fq2wNzWop2qk5qsyg+GgYMgl12iagXcnyb1HEX8Lxt
         c8UfLAZW5NdY2RwVI99+jexGsTPwcXfeVGwm1lAXrt1kyDDyM3MElvsqG5wFNdrpfYaR
         DLF8nL2B3j6fcXS/q/iz5gieZQo9drFmAzJV2n2xSEaihPWS35XIv0XeVJPNJ6Xo2SfD
         TDZxkQ1pX3pKENAxd9miAT0+fDIjdj/oiMOIzS9iPk9z0DRfSqVtfMNC2uXGLRJVyITg
         51PW0+/ROmY6W/+vpSCZFzRMZyijnpIYeb6fBXJViz1yFmGJ7YJqttPrInY1yFRGr25e
         N2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063269; x=1798668069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gll8O4AbVJlRtjAsoAzNxWqQ/4ph/wOZhFwKM4EpwqY=;
        b=EZPmEz0tm8I3lEM1cfX9Wzlr7G7bGkiLopTWRtFhPbi1c0rw59YX1pSa4s16Xrxum3
         H0vBrvCxlWqYxpnHOMgAt3WdYYtDrEAhCNeTpYsWuRrZzTDZ9UYmfNaC+Arlb+0Z3LTD
         o0XuTGAwCOGpgJ0jYJ0U5ec9OrzMPELfOwKYr3B1iGomWlBJv9MXQlqzAahLBffjTjVd
         t/nG/muNlUSgmrbsjY5VBxhwjUJxFnb6vWQIbhtG5qhaROAQrt8+3GkROg/7mg/koDlo
         BKqXkSiKXLuxKQD4RKHoYRku/wW2luOfnTMrPstP8ijAEhctaSrYVcBDvq+ccoogmrF3
         CIYQ==
X-Forwarded-Encrypted: i=1; AL+hErG3IrX1ILG3/WKvLSPornFtOZRzlGaD3xA9mQyLaGDKdqUtVXtZZiZVwQWvUzfb6w2rlBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+AyByk91ha9o6jKSVeng1klrhfEb0VKbCf2oOgRDY1ZyXMfbg
	QeGDnVGk0od7YIVAUpzz3XzZaw0lTH5lLkUWL3IZ40mbjXD8a8Ro50oG
X-Gm-Gg: AZFdTZc8uCO6sFBWRZTZbpakYNiSYvV5aSLPyxauxJUP8vF5CFeuJbIoREpYYbY7Hdy
	Ct5IjtLaT+iX+k5PkN9lTZFgtjyq2MxDliexyOIQnUil2oFVU/TOIhTMEXZdPV/iZUNSSCt5b1A
	p43BAiKM2PkpBH2sbZm/mvaFDa8jULyDLg15PWkxieL8+yyUS8RVPG3cCLdBwBE8FzlLKoakZ0V
	+ul5VgfoMt+y82oTTM+bisPN//gwv7c9NdqRvG/IkUUevW0KOslfyl02dnrMRyQuWTiyZx0qIs+
	SBqf1qxrzcshvJJrsA3Us4i+VDPCa5BN1m3hLZ8dXarXoZBTJHeo/3X4zTfOt6zZ5ulWGcEpFVj
	t54p9zyYUfkEvp7VuCfOJtBfDrWtBrbKJKlIVkcIehyNw3/ClVL8fCn1y0y/ugkx8/xGgV5lcTJ
	YgYPvLUAwM7qmnq1Jr11LZcHPC0tnMsjk647dH9euY+ifztS2D71lBjFaiMwUiJycqQgRM5xrHS
	xeKT6o/9eDfCBy+niXFmq8TE5yKK91/CZLJ7GservU9WjHdAih4wE7eXYD2go9ffoFRg2oCwKD1
	MitSaauDBk55ptkgZqlwMrv2vEYoMqHxTouUq8vugzFCDaT5jrCqkXbujOn8LBEgq7KSLT3VQrk
	8IUGFhhPtLukNUrEPH/idMWPV8w==
X-Received: by 2002:a05:622a:647:b0:560:50e7:34be with SMTP id d75a77b69052e-5608f46fd63mr129636711cf.54.1798063267937;
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653e22sm128646961cf.14.2026.12.23.14.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:07 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Thu, 24 Dec 2026 01:00:55 +0300
Message-ID: <20261223220056.58-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

svm_check_emulate_instruction() tests SVM_EXITINTINFO_TYPE_MASK to detect
event vectoring, but an external interrupt has type 0, so a #NPF while
delivering an external interrupt is misclassified as non-vectoring and
emulation proceeds.  Test SVM_EXITINTINFO_VALID instead, matching VMX's
use of VECTORING_INFO_VALID_MASK.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index 4155930ed8ff..2a368654e99a 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5293,7 +5293,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

