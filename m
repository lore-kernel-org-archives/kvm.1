Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786761;
	b=UHgqUsjnuJlgRsq+tZVbPTs13Em9x5yare1AHfEP/geFq3s3rjxeIRoNBHWvMHo+xzPG
	 THH7zhzobAH1kTxiSrnwE8IQuou6/ckNdTKtt9U3guMciRnt3RlQTDeoik2EanuNmjRLz
	 eBZof1nTblVr1XyF4J5lrNgmjalKfRosKW3gbyZkDP/FK5HVzDZWfd7FqpLl/MmrUJafS
	 sK0kV6dBuSvLq9zPqM1T2FfBCAUeayORXyUtHX/UCi4V/zZgizBnZ0kUknEq05v0Cf/da
	 AAK2mrkRsZrVai+uSZleAh37ivoUCFV4qZgEqwJeN2jLizqSRQ22eRtPFFoUy+Ip0tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
	b=glCJMpuek0QwhVNsb8ApRoOSmypJ1qvTrg1g5in3+lUs2wBOLfblKC9xjsEwkRu/BBnJ
	 +/jE0SBzdD4+k9cUXCVS7HNVzS/KE2ECVJHmXFOgzTYvxeVIPgmPteWJqglY/ZC0ojdGu
	 crkshevwooiJi6NqBmRTvtWP3EwlQvXiLJh3Re7CwlTjtym/4UoYiQx9glhCPcR6WuMY4
	 ppkuW0AEqhiC+Jq0sZbQD/PLqYD42DNg34PXKJQ+5OYgVz1EHLG5q1W4prQzQWCPdzrOX
	 7YCkanCS1cel9pJ95YFmyX3bDHcxF5Va5mmilzxLbTvARjGkEPFBlbNVRAEnNQEdtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8F6606A697
	for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 17:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8F6606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sny8cttY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95275a6db79so110387385a.0
        for <kvm@vger.kernel.org>; Sun, 20 Dec 2026 09:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786759; x=1798391559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=Sny8cttYy5tn6D6HopsAXTtMdccX2eoe2MIsRqhHx6dOJ7wrHvEXLSxWCZfpLtW3ZX
         mnFIG7Ee2F/l6clD4oJ1f+A4ZxtYbfcT3bArN8OSesEB5tAabZejZ4n0xUX/fAtfIfU+
         hxLJ1triiyL+284mM/cF/2XBdyt8mi+ng2Hogi/4809iTcOzlbiK5DmZacstpWisUWQW
         UcvEhM5Ab4Vlwm9EqzPqFDhaD5VwnXYFWzcYbsFkFzJL3dEAoFjm/bZKSHCGhHk+4/jL
         w0NeR2rX6lf3ee5gBJUymPNjQFqg99yIjumWOUxCFDUGv28HDMcNc/7SS++Ud8ESGj26
         mMfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786759; x=1798391559;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kls3Z/wbxaARRTWLx3r6mVMQ+K15e6lNKxVcxns8PYk=;
        b=sXCbAopuFzZytVjwyNe3V0BJ0qkwlKTCIaqhnnOfVanSPtFj7J5qu8ujRcBI1MmtMN
         ucfySgl9Y2o2Tw4fr08rUhOTlMcgzTPJD5bHGTOgsTGW0apwRc5YPq/Hqnczt3m9HLqr
         UtzccgjvLkkyKlxs8TGc7M/aDNvUfcnwatr2q999QM18lv8VnBnOJdTaPP8ahL996LZb
         5QJ52ym2mFRYxbqvhaR93a/1n+ME6r9EipAQBkP++BG7rwX2Q4AyHE2xfOI9jFqdPFVL
         tVFiV9K+4AeK2lP4VPv9LH6eVYjEb14gJIabuLgXOs1ey+fTRMPPm2U7nxiGEXxUlI2j
         6REQ==
X-Forwarded-Encrypted: i=1; AL+hErGRR0LA7RT4oK5giCexeemZ/YBiiAYqBPEbbL/BmCWZiWI1gqFHlDgkkHcC1pSVk6T+D60=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPXiGLNMxWMhap+iRZpDnaoILbina4tm6CxFE/txEyvPN2gjkH
	uDmRmbSVceZgdgxr8gqY1wr7x/gkbtS4/8bTpqLf+2Tqon7Q7zKKbRle
X-Gm-Gg: AZFdTZd4AdM085YoOzSb654rpeWj7hCVArk2x9XTuy7zTvuf0bFsKR3jXzqzTP9i9qi
	QK5cBrLMa4hdS4FImCMhOFE5zdbTJY8xTsVg49pGFToGJ3ufpBr9lUjIRTBWoYvod/nG/DeO9eW
	LnHYqC0MrgKWfwmljP4U0UpBwijy5l25u97xqr6QhTenVtSegjFDDNHObpxYedmAUYGn9f2lpU4
	d6wWgFauvr5ZunbTutIdkrwMeKKaFOqie2U+cBb8Fd6y7tCqS1JXRFTA2MwC+LaMbmiTQjOyXuk
	57z1YZkK8kd7B6tXisNlrClbY89xGSDssEl5tf9yrJQ6qdCENJI32LqS1FS1+iNL4+3hVoNjgpy
	wPm5cqPHvIqsMB2yMhafu6nixBmIBcgXRzNFQGBqmWx9oLOUmIjAx6N7AUOCTEV8PeCIQBQwdKy
	PHfKPx6ll/4MCbucQ/sTovghYfEy5R7zW2Knt12UQeKSERtGwvwB4uAzXpVHiWGghSiM0GXZzTB
	bgbCbcgj7e1PyWnOekMHppLp3h3yUEQBa8JB/mLKTC0MCymYUICIPeEX3d4gAl9WfERd9sAGV68
	slEy68RgwYdlnxA2ICnOYMkS4pWpk3hDlzIt+qvqmjEXow1b988iqfTclWnQL3s4+GkDwxADarS
	UZMBKfZy+kSunFvr13IuR4vd22w==
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr593045985a.35.1797786759458;
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95426a5efc9sm41749285a.11.2026.12.20.09.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring
Date: Sun, 20 Dec 2026 20:12:28 +0300
Message-ID: <20261220171229.35156-4-ndokutovich@gmail.com>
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
index 65eff5793220..db897a7d70d6 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -5289,7 +5289,7 @@ static int svm_check_emulate_instruction(struct kvm_vcpu *vcpu, int emul_type,
 	u64 error_code;
 
 	/* Check that emulation is possible during event vectoring */
-	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_TYPE_MASK) &&
+	if ((svm->vmcb->control.exit_int_info & SVM_EXITINTINFO_VALID) &&
 	    !kvm_can_emulate_event_vectoring(emul_type))
 		return X86EMUL_UNHANDLEABLE_VECTORING;
 
-- 
2.43.0

