Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837212;
	b=ppKGcd1/awSeTpCdlhdn4tdiERtBi3dM8MkArEeGi6x7FCTa+xrlgrQ3/HE/QgQ+ieHR
	 oz8M/EjijaPy8oyGxI69skvCoWRbH9r490OSfvb2YFg1WyURQjfNJEvlLPt7UmYHuCPIT
	 tnHJO3mx22z7NS3/lwc5ASnCRbVwYjv7jSEkLBVLgyHxiuyy7+PivZi/q/Yo5qPOSp7Jv
	 RXfiA5JGpHE9RMJMPYMbt7BwKbVx/++S8NgfXsv5DuJGF6gr6Fm2/bPpoqTZUrV2OHAbE
	 5AUwcG1cf+CJbPGAo1GNN9VSIFz7paNwxxfxc8hCWZGLzh80vTmy3hfj+32NI0O8c/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
	b=ZajcmE9lN1OeO0ZvRY1+TyDBRr7XxOXM4YJz29L9ArrDOJ7UbhEht9hxz3Aaec65PNxZ
	 kyPZpaaXqLbrldQezaGDuiaUjzC612LijJG/jczviGGhfxmTI8fTfKbLscPY0SW6ah1p9
	 xfbknZZ0D600M7clBuNoAjgRTiTWDX2fbBdmb06TKC4FZsQ1fUBApQt+lWKNdecaBFks3
	 js9B8ypNK2M733OWFFKmssBv5V2Ja3ZAq+TRdAlWjzT7nRaMrTK6oZ3WOZKtFQHSMOGSB
	 2Cp+soStc1T8fNoUiLv7p34QxdUtxzLfJwvlxKfXInea0hJoZhUOCl5/gIG6IB3vW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ4IJIAC;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A485606A680
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 17:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A485606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ4IJIAC
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so182448c88.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 09:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837211; x=1797442011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
        b=EZ4IJIACC9N6ndvxihL4OSpNMzGxj4MbYuBQjq6k7XcKLhF7Mx021HBD/zIw74AiJ1
         jJX3E7sP62L9Ww7hG20elBXsrjEq1X+nX7mg8sWkl4/JDaoWexxVhiSyulmDAf4x9URG
         0AqqarZAoeZAumTq7I+nKfMr5RhPBCfi2oTMOsvbkBGgF75GNVQbM/dQLmiDgVhcSrq8
         cL8g2tHqhMd/MrcI/M7NMCDSrryTayHF6gbCW2ELpZDjRAyu05FapIeL3FGV/jD3HC0Y
         bfDwzcQqv6JzK9AMmzEKEI7Cx5uEohR3ptmm2OhIPfgKJpDWieMpbbQ2/cZEnzaS8fhr
         n3lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837211; x=1797442011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sf3eHWeWbT4YT+0CdZwDVQFmg2Lu+jpEuJqjZeQTxQ=;
        b=h0BqDE+h3O21AJ+F4aCUVInNkQ6sUbcqcxnnQivoAxbhy9M5Vvd72+0VZkrZ+j5Otn
         VJBx8p8kA8Kyd98Pm0Vy4PJVU0UEubNx6gEFoJHfI/bRBsRF2433VOs2ZR46w2aBMtSb
         e3qQutKSY/9Bu2PQ0BVvBcPrEQUIQlKz55Cv7C6xBQnoCKoBGCChnruDSp73dOJhWP1p
         pCsA7gOhsK3UwAiUrLSfP4GpIdLgmJRkYJ2pjayObXEwBwpi6/cezyx1vB1KKqIF4G/b
         /vaOjaMuI1OgRF0Wavy17m314CIUG9C4ius9gmhVTo0ur/MU17oMFUIz1xttcSecEqu/
         2ReQ==
X-Forwarded-Encrypted: i=1; AL+hErEom75X2l7rIBYZNcziB3BvfnjhcDNz9lhFXjjYOJb1/XUfizYM6PFakUACtx9mV5vgmIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8KlA70l/PwEPBENfRP1jQfP/6fKEdCZG1or5I+lOEPTzw8as6
	8PG4zDgNqIq1r2gmcnGM4gx8hrY7D3Gfqrqeoo6BPmwFRuFwhW+g38Ju
X-Gm-Gg: AZFdTZcI8P486SDH6KdO8iTxsT76RustQRaLEp54v0tlRxiQV4lBuf/Zy70pictzoj6
	gXO14HS4+YDtzgAQI/97ssxko0PwONyxcnyh8VFhe6HxTglqVlb1LCAU5SPfTN31DdAxW+IO7rI
	a8U5R4U1QVH1660Injr1uLxFMq/MZG87Ee8LFHuY61k8M2WpjIeD+Bj5YZSop5ZQMqGz1fLhSw/
	mH0qdI4Q+uubefDSNb2LxLkMnsPOo2G4XAxyueCES4KpPrbOT9BeRiQG2vkiljOLuwgcaVs/4+y
	NbuNjqEavFkiSBgU/zSC/7AY5Bj920n2uYAQAf3OivF/srUuC4fXzV3jXeUERItf3li5GvRQzpv
	7nShkWUZvI8dwBBT4DV5jIzddJlCqZNiPJo7inbfxIZakNV+tqvCIDh1uuxHNBv0hg2fRVV6RN/
	4D/XgE2sqWLcUIaJ41MVsbiQGXc+qcZ0J4kL9is8sqobRAohbSHVlu5PaTyQWfm4w/saHcNkkut
	5X5b2WqM5cTXeAqKFXQ9o2XtrILcRvI2UEdE2VMy2nxUrErO1+t4cnt4Xl6Ar9qtjnq5SnfxbE1
	2191XFMwxkMLqGT6A3hxjcl4Xo1HQnmBwQzzh01y4d64GrGht9+sp0CIzEHD6PjxJ6hSkNVY1jB
	vEqUdaZE=
X-Received: by 2002:a05:701b:2219:b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b5fe84e71cmr2507181c88.23.1796837211203;
        Wed, 09 Dec 2026 09:26:51 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66d5c8sm9484145c88.8.2026.12.09.09.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:50 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] KVM: nVMX: Check that the guest's IA32_S_CET is canonical on VM-Enter
Date: Wed,  9 Dec 2026 17:26:47 +0000
Message-ID: <20261209172647.2449922-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axlKAkcgzn_DZ7El@intel.com>
References: <axlKAkcgzn_DZ7El@intel.com>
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

On Wed, Dec 09, 2026 at 08:30:58PM +0800, Chao Gao wrote:
> Thanks for the patch. While looking at it, I noticed that
> kvm_is_valid_u_s_cet() does not check that the value is canonical.
> Maybe we should add the check there, which would fix this nested
> consistency check as well. It would be good to add some test cases to
> msrs_test.c too.

Agreed. The SDM (Vol. 4, Table 2-2, IA32_U_CET) says the value cannot
represent a non-canonical address on processors that support Intel 64,
the same wording as for the SSP MSRs, which KVM already checks on
WRMSR. In v3 I will move the check into kvm_is_valid_u_s_cet() and add
non-canonical U_CET and S_CET cases to msrs_test.c. The host-state
change stays, since the common check then covers the host's IA32_S_CET
as well.

> Also, I am not sure why kvm_is_valid_u_s_cet() has this check:
>
> 	if (!IS_ALIGNED(CET_US_LEGACY_BITMAP_BASE(data), 4))
>
> I do not see such a requirement in the SDM. I guess I need to run some
> tests to confirm.

I could not find one either. The same table describes bits 63:12 only
as bits 63:12 of the bitmap's linear address. I have no CET hardware to
test it on, so I will leave that check as it is.

Thanks,
Zihui
