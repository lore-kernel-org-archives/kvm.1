Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196945;
	b=vSiGZYLtaXfPFWv1enQWCnm4bZwtauHBKc6PeAjWtawy9uaBUpakOBGSIO1QssWhvAJ6
	 nXOMbMBEpQk7UenNRZnv+3U4B/AAJYCC27/05kr91dISXZoM8s59b/hnlQk2a+KDcGYzo
	 gJQFNWIfc43Uaw4AXHhgmUvQCl5NIcHrTgIBcGTKpXrMxzg4W3ISLph4B56W88wa7eIII
	 wH4zgOsG4t+6/CKTA4eSQ7Mjhs6QoiA1PVf+kBXmQzmyNhIdwUELlPs8smgHJdvAMhE1E
	 bWVpKuNWRrzwy2NID7BInPUkKAmt+q/SKuh2acsXOcSv6wb6uqOCP3YZw+tsl44WDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196945;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=hdULZLq4v/odOAcGwW8TaSDCCzl0z+3+YfFbWEI0Sko=;
	b=ua7jwYY7zMxqKrc5urTRVYwlvvWC3xOCUT6tNK9vlF4KoYh0ajNZSz6+gGx+z1wBxJcY
	 ZjJmoEHU6OE4JukD1p5Me5my8IVyfkchly9YHgEWST4g3GFGHRnXC1gh4djf+S2o1WGoe
	 tPqaN4kZRg0+orzDldvGMVIatxEPUt68nRw9ai1Zc/VKhcyUbFCTavd5JjjDAs/x/g10J
	 2rPknahCzrmYQtSbM/qSDnmRoZQZtj5E2YZyDmF6B6z/35Zxg+vnMvGfyFB36Olg7wDhK
	 NblD9PBMjkZ6qvw8O5f0YOwuvnAgc0dYx+VDbSQSrMtRktT35xt2FtDXZbs153MmIyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=TFcFDluW;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43601606A321;
	Fri, 25 Dec 2026 11:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43601606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=TFcFDluW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=hdULZLq4v/odOAcGwW8TaSDCCzl0z+3+YfFbWEI0Sko=; b=TFcFDluWGt63ngZjcaE10ql/kJ
	w8clrVlFKsvd0ZGxwd39EUtNw3sBgIMgd2ZMprhT/AHdat6Bxd7VNo53W4+L+KVg6PVTJnYBzckYg
	9zJajTTWaMfOrhi08UdbHObeOqgbmaxBTLxDowkmKtpf+s1ERkXtd2SkQP79uzydS9+LTNHB7ofPS
	S2vpWrNNlDUWGJZmvs20Gvtr8KgmGJPpzhc612n29xli+I88WhvC94xJEAy/v3AhXlbydgZNDetqj
	SVNuzLXdGViBMZEFBh4AT4/A/JLhrpIeLZyP2Dt2VaZrPkw5xRHDtxjwQlvnUY+xAGFsEeBQoiOIv
	sugmVqBg==;
Received: from mailer.gwdg.de ([134.76.10.26]:56508)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3AV-009bTn-1W;
	Fri, 25 Dec 2026 12:09:03 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3AV-000000001Lz-1n10;
	Fri, 25 Dec 2026 12:09:03 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:09:02 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>
Subject: Re: [PATCH 0/2] KVM: x86/mmu: Fix dirty logging of L2's page tables
Date: Fri, 25 Dec 2026 12:08:55 +0100
Message-ID: <20261225110855.4097084-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
References: <cover.1798169403.git.amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-GWD-06.um.gwdg.de (10.108.142.59) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

I forgot to sign off on the patches, sorry.  Sashiko also found a few
problems in the selftest, e.g. a check that can never fail.  I'll fix those
in v2 after the holidays.  Patch 1 won't change.

For both patches:

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
