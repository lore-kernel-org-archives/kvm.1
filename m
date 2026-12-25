Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197048;
	b=BD41ClDnApGFvTmlbr9WmOFJSOCsnnCwPPWRK0AI+BGd6QC4El5GoafkHWN1zCe88Ke7
	 bV5wVzQSK4zPXnuQgfG+5+QEYe23tqJbbbYXGabpUURponbkl7cLftaSrCJ5R3k7hfbQ/
	 +6Zh0WZ5QLMdT5MyZoAFjqKUcU7EUCv5nMMGZwSYobs1H/r4nzB7/1K8RxP4kHwyrLAOZ
	 IUQusP5FmUA+Ai6XlzUiBHuH4TiGRLOMSh0ay04iA3y7yTK5+IPhJ14QG9VnpH3TqDZZe
	 TYugKwdBIYfFQ57oS9ehVzjpuyFYlP0SkJ+9NVXKGXnZlMKM0aztzvyTdtRRxos0dYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197048;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=WQ65pseBMEuyMP5LjUkZ3PCfbaC9wAAW9LhFbEehGfo=;
	b=wPblG6WlqArxirmZF8BOd+bPRwr6x0y1PEwKo1OdNOLutFYoFrKAEFGvoXZNdPCzbAwy
	 e3s5/SnzITDHyEYO/vViRudU21+AKYc9CUmp0mYhp6wpV002TlDyM+t4vWzTekvUN/yz2
	 U3/6uGKjJbvkHPWV60QjqgAS4RmA+F1naAsPhMAtIBUjXiXimwE3/Q988kRlA/rxnMU6J
	 MuV9Ppv+izWipNmqDzDb7B/HAcrHmhM3odmFMWR1rTOeQPUXYPPQuWbpwKaLsQi0KRIHM
	 RgIjeGOvpRSB4s+DNTgDGIdbUkRBGEV5vrdAdRDydgpp4Mhgcvl+SBlerheK8A6A3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MoJExWe2;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5252E606A31F;
	Fri, 25 Dec 2026 11:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5252E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MoJExWe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=WQ65pseBMEuyMP5LjUkZ3PCfbaC9wAAW9LhFbEehGfo=; b=MoJExWe2nKO+Xh2B8wlnF6wsLx
	4r1kk1KM3xDmlndI+1CGmllNZoJgW5lfdiEMVHzBGsUKmMai2ombcx320/E4tUAB4hmsKO0uisDH/
	Y61XNKrTgcO93LGbz5K1gqyOO3oPzJc6+fRY7MCtpRs27tTEbEP/aLR3XNMgtyz2wEUFq5pLkw3tl
	ertKThvt1AVcLWWt2jS4x53Kgp3CNySekzeP8ZJM+moyLg90WiENY2q3XlpEOu+G4oCPixrt0GYBj
	ABZMZqGvhT0SswK5NUwfoAvzXC4FRPkFblmRUara6ulKnEJV0CLEmy2mOkfe/0v/cQBHQAbX0y2j1
	rBaubZEw==;
Received: from mailer.gwdg.de ([134.76.10.26]:55625)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3C8-009bVE-2Y;
	Fri, 25 Dec 2026 12:10:44 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3C8-000000001XU-356F;
	Fri, 25 Dec 2026 12:10:44 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:10:44 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <mlevitsk@redhat.com>, <santosh.shukla@amd.com>,
	<yosry@kernel.org>, <jmattson@google.com>
Subject: Re: [PATCH v2 0/2] KVM: x86: Guest-triggerable WARN in svm_enable_nmi_window() via SMI + two NMIs
Date: Fri, 25 Dec 2026 12:10:13 +0100
Message-ID: <20261225111013.4098155-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
References: <20261222114817.2449710-1-amirmohammad.eftekhar@cispa.de>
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

> XXX RETEST v2 BEFORE SENDING (selftest and the three variants on the AMD box, selftest on Intel); then delete this line XXX

Please ignore this line, it's a leftover note to myself.

These are the results for v2, on kvm-x86/next 692aec42b449, this time in
VMs on the two boxes.  On the Zen 4 (vNMI on), the WARN fires 3/3 without
patch 1 and 0/3 with it, for each of KVM_NMI/KVM_SMI from userspace, the
single vCPU with CLGI/STGI, the same with VMRUN, and the selftest.  The
variant with IPIs from another vCPU depends more on timing in a VM: 17 out
of 1104 runs hit the WARN without patch 1, and none out of 897 with it.
On the i7-1355U the selftest fails 3/3 without patch 1 and passes 3/3 with
it.

Thanks,
Amirmohammad
