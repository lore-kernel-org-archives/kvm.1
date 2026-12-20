Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795653;
	b=1Y8EUmzywB6MFuP0owTNIp5AmuyifR1fwrwkAzw2rO0EaM3evSbtL58x/zpU92dICJTn
	 uhrc87hgkjhJxJxSNJNLtOLrTScGt0nAghGoDsslxStYlpZzdSq5cyfIUrH16AEacN54X
	 WyV49KrFWl5Uu7JDvtGETV71LVYBI7E7ULh48fuFRXP1WeyerQZBdoeYIJaRv2YN54Jon
	 Jm6n+27izWcaYJHrS062iKE++NseQcEtIe7GxU/A+8nNshonxvqM8qDGmHJzTtZfFzBmV
	 /k8qzv2fGqa1RCWrYV6x6vylVKTrOTAhkV8l6gWO8kW8Q++BFNhtdje36ZPup+mElBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
	b=FCkfRTNUWx9h2COMH9seG4nKvCk1MHRjwC+SfcrQODteywhquU7+0GZeahA+NO/zqkVC
	 5gZ9qo0MoCAzj82XWtnX1Ip/2B9fZEV428ier7JpMLUYDl03BiNsUdNgotiXdoPd9DdRW
	 BOlB5TyNq+7iGNzeZImr/xVsO1dNipJTeaE1HVzFTbt4ORI2OENCuHpmFrhlDXZ9LPh/B
	 QvGqWU4F2I4WXrQNhgNFg/wFpd5q+XYhNDT0MHt8fIHktsPkH+YHbfkCuRbNIf4hmtOfL
	 0NMewjBGc+QZ5MG7PxhefRBz39dJvBhmu1httoTXRoCuV2OMYk4/n6zV+K73NH0n9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992C5606A337
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 19:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992C5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jau0QttW
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94bc68130cfso318437885a.2
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 11:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795651; x=1798400451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=Jau0QttWOBBv9Q0Pfhf5zDJu+iePeYbM1U4Ms5rLy0Go8WraYqwZm60T9CJDVfOvQw
         JDKFjk/GpUtVPNUI6Yy9KBIcNuq8MPbpjxkDS4cDwraqDQMPIbXtf1w8JfQyl8nLVvsv
         VoGPXsGXlhfqm4H5KSuOTRDd8PLUKH7yn1gxsZVcKEfek83pWaeQUMK48vyRUs9xTjSz
         QZcbJAMgrSY0zzi/WPCiHRsvyD3LhuiGM5GUs2YgbX4Ck3nROws9eTfqzeegAa/5t2LW
         4xytW+Z0nb6l2da0Sgn70A4k4z+WgBj3w61bQxj89q2Uy6v6uX6gVOlgenxxXROCTZBc
         GQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795651; x=1798400451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwY4upqZtJeExt8RkrAg+erSIin36vLTBcn6Nr5dI9M=;
        b=XfRjGVw2EHJJg8mPLHoj7KEilbXuZh8mXB0O2vkYbYA5LxHdW/zqRmIcitL04D6+a2
         PWGtZTA0N8OwTmjvwdMh4gJz5v9QT7nRtTj9fOrYjAuPY0McBLD+VzQ/rPhEx45Rv3H1
         5engFewPJLpDw0DE8WVKVNrRL2M4ASmpu9MqNc4vH45WSNuuDZpXp3aLOv2eGyZy7tnL
         crjZcq/1ge+ppT6Tv9J9+j4wLKpnM2ysHQWAJbtv8UQ4EQbKi+yfe6ejjlBgMbrJwidU
         RlHEDKpuTIUMWnV++C9g05z/qHy5/oDH4bUlrG1vnbCepTyIkshTKcYml2/b9J9YUhgW
         /dQg==
X-Forwarded-Encrypted: i=1; AL+hErEzSBSffAgZZ82xRub+X6Vh2OF71ReSZSE0ZtTU/Esx4Jn/jExmrwu/fw4mt3iBK4fwQL0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtvagm+UZ8qezySIHcldOpGjPPrCM4AKGX8fpb89RFgeKn3n47
	O+IHAt88Y4A+44Vlb0fgFVQ88qIGm5aUDTAyz4pJUoi0Gs0pK1zM8YB4
X-Gm-Gg: AZFdTZdWpHSssX0S/pfCfYB/uE73hWZcR5e2781bYSvSPXp5NB8I8NYxl4it7wMRLTV
	J7zjZCIVbBYMKIl4vYX++dbEnaHazpSQinbCg2OWJ6LWGLbFkakB79ds27jrjdg5dOB5SDwff/w
	uYo7TyJa6jyvGShfe8HYW9bEH2aq51CQDuVsb8gilPKA5H2btd3HkfhWxR//92d6jucxrn1peAE
	vKhqn3/plCwRTA9c8Ynmbl4pYtsP8i2UipwDchE2BRFlpMaZjweja+4LpMvQ5epI/o6dAbQbSL1
	zJMfESAiXer1/AlI9Z5zdYWUzPMfmWBeAqe2rNDh6kdnVbFmmV+sMSkpcJBg6HhO0mnZ3DpXvpZ
	pqi6Y6108L0YC9Msv3g3NgKhYjxN9KEEvGpdcv1ouQemLtRPeqA0O0oEzhbbYLpLw/DYPrEYeI0
	jlS29GQw/v38/bg3uZvewZPhfK/sjPYhkvdi2wac3Y3+mK5VQgw9wSEItfHLacWVQo7av1q0Whq
	61pqSapSlUW65DkeLkq9EeJsbecWVyg8IXXG4yqH87a7rcFBBZdyYWGr68DFR3TPPQENohUX4aE
	6eXk810HPMRK5Nlk6PbJOdLs4S8JMmD6A8TG9BlAIwNusdtROt6sRxRGI1t5NpA1mIfdqqsd+R+
	nhZGs6ICcbuDJrjMaCWJqlfqI1Q==
X-Received: by 2002:a05:620a:2309:20b0:949:ba11:9612 with SMTP id af79cd13be357-951ddf94b57mr665546485a.69.1797795651661;
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952e6bdbbe0sm248735085a.7.2026.12.20.11.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:40:51 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 22:40:37 +0300
Message-ID: <20261220194038.58967-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220194038.58967-1-ndokutovich@gmail.com>
References: <20261220194038.58967-1-ndokutovich@gmail.com>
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

Note: on trees that contain
commit 01cde4eaaeca ("KVM: SVM: Add support for expedited writes to the fast MMIO bus"),
apply "KVM: SVM: Report event vectoring error on NPF" first.  Without that
fix, the newly detected vectoring return would hit the old early return 1
in npf_interception().  Trees without that commit (e.g. 6.18.y) can
take this patch alone.

Fixes: 7bd7ff99110a ("KVM: SVM: Handle event vectoring error in check_emulate_instruction()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index be43c6ece2c8..2f8eb10889a7 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5296,7 +5296,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

