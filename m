Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201308;
	b=F75dxuBd3cnp/qjf1/Nkd6KJM7Ol6hQgw3Y5xisvxf8t97JC6aDrrKKgiCcJ0Ve56ltr
	 /zSqRkvhFzxhMC1gt/h1IjeV39BAe8RfVSqBAu0tHbCgGbRmCYbA6fS/skqoZZEAfNRoN
	 Daiu9KfSvAauGqXg+vFb9wUZPz3jIjpjHt/6CEC1AV5O4RsGAZa5aDbchUfvz29r+t+yB
	 Vl3Omry3t6sVXDFC+Q+Eu8Wa0j3RAlbOYQVDos0EBNisNO3iD+p1XJCMxudc5nvxK7zkb
	 8TUSSXlJQeY9k5Jy4gxLKoDfI0BdJDoIPaa7IKf/bmRuc6NuHUjloRrppFr7UihX1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201308;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=vzl7C3LfJlWEv59/1YNbMyqq65+6xkeN6xYvWej6pd8=;
	b=CHUoyC/lmTEYrBWpHfo1P03QhwE1lkJ5IdDy722FQ4AXuu+p3ssM6vTE6WaZ1gxx20Yf
	 57PeJjXnE8JTfOfshEoxRUXBiNQGuTeA2HId63Eg6+3X6F+0jqcJf8Cfpcec04XH6i37A
	 GIsngLEgvTXMrbUVNllAq5WSiPrQ1B7ppTvg9sAbAhbnPLaA2T1XC9mBbMKEZuAE/U+Ym
	 CNw/9SYGw8JdyeT8tGYPlyG2w/o7GUssf6xciEQWVET/Vbyl+pE0Ll+oHed7Afp+g1N4e
	 jIQcf3Wn+A9uDdmyL8qbftk5x/Vv6kVGdDHkVQUyZhOomsDY55CXij0tSsPqx1B4/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=CiBMVhJw;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0970D606A31A;
	Fri, 25 Dec 2026 12:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0970D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=CiBMVhJw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=vzl7C3LfJlWEv59/1YNbMyqq65+6xkeN6xYvWej6pd8=; b=CiBMVhJw22oUwbm6++FJvMbm8v
	mtErzDOhtms8+lxg1qEqW/cVW1VlP5ltl5r3wdk8uSxfN1qaeupNVD+PUMvURqOw7DYgC3MeoM4cx
	/NmdPBNBkfDZkVJr3ltM8YvKKEk7zqSQu2BydJ/F68xw+zUbwK9RMC11C9zFVSFw/Lr00NVyEJLp0
	5hcWuVM5v/W84oMB2EFWzXY2EcHreQpWThfxbbWq35ZCVaE1J49na1jFr9qXf6F23Ndj4jN7fLcFH
	vXLLiao/YCvKzVkWd1jg4+ZKa9q7DdUNnM1GkbZ/nP4l8Zhnr4Ba95AC3WCqlXhqchGQ2jbgBBIuN
	iIuAUgYg==;
Received: from mailer.gwdg.de ([134.76.10.26]:40748)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4Iq-009c0X-0M;
	Fri, 25 Dec 2026 13:21:44 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4Iq-000000009ib-0G20;
	Fri, 25 Dec 2026 13:21:44 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 13:21:43 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <yosry@kernel.org>, <jmattson@google.com>
Subject: Re: [PATCH 1/2] KVM: nSVM: Reset the MMU when forcefully leaving nested
Date: Fri, 25 Dec 2026 13:21:32 +0100
Message-ID: <20261225122132.4175910-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225111101.4098522-1-amirmohammad.eftekhar@cispa.de>
References: <20261225111101.4098522-1-amirmohammad.eftekhar@cispa.de>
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
Content-Type: text/plain
X-ClientProxiedBy: MBX19-SUB-07.um.gwdg.de (10.108.142.72) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Please don't apply this one.  The automated review is right: at this point
vcpu->arch still has L2's CR0, CR4 and EFER, so kvm_mmu_reset_context() sets
up the MMU for L2's paging mode and not for L1's.

The bug from the cover letter is still there, but the fix has to load L1's
state first, e.g. by going through nested_svm_vmexit().  I'll test whatever
does that, and fix the selftest as the review suggests.

Thanks,
Amirmohammad
