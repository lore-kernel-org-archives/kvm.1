Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869099;
	b=bTjOinCx3nTl4OjQDo++h37hYQfxQutC1MzjC3GwuCBfZYAlPLsrnPdQQpef6H6XuRT9
	 jfmO5NyzXCt8d0B0k3QskhzNM7zIASIsQjHAEGk0mrfjJ/82SmN2TClgASh21ght73tHR
	 zlfEq6WSMVrXMHEjGNVfQr4PjYGZjzU/3WOX+pRFq7q8SlPeqaslAZST8aomZlwpH+3yS
	 XwKqT7+ljsITui/CJTXEwcaBneP4hfv2UcZ73CAcKdJbEPMld7EGjq3PVLCWvi5jglGId
	 K9yonLjy2n2jFOgYACN2Gr7Fv3EPHsWtcTpWA0z0ZYDjrIx4fRGKlrGUME5YGBdeIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869099;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=9LNAFIKoI+K3lDVHMv3MKQtFzcH8eEKvZ0tOZhA/jLY=;
	b=aYGkK/Fuq447K9EfY8bRUTHEAd3bDZZ9gZBnKrqq957K1n2IjrzL6eSat8nQipFWXqDH
	 fPXQ6F8nsvyLIeb2DN+eInbwqNyzYmddkF9KLMVMXhWCq4TGYs1gTWz5ZYOgBPG2Buapu
	 Z/SE2hgVhsQgBJDWlP+JQp+wLM+1RUTSs/aA86uQIMpvF2C5eFEl65aeLyJMt3TEaJyEp
	 kIIKqsN8HOqF+XD1z3Co9YpulJJ13PWTUky69eFcqJSrY8Kptn8rz1oPdDurf2ITKY1sj
	 Pz4fv5SLLBcBWTyzCix1sVV3lCq0Se43E679OqRJpaJJhKMqpz9DOC4P0XPGyU34XFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=h7odQWms;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3702606A333;
	Mon, 21 Dec 2026 16:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3702606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=h7odQWms
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=9LNAFIKoI+K3lDVHMv3MKQtFzcH8eEKvZ0tOZhA/jLY=; b=h7odQWmsqtMNm4iBqb0mEYV16U
	z5MeQ8ud521qcH6UL6hlgjCliFSYenbrnLJXMJ51sYr+vJmYWiVAYhBGXp+nD5Us/gorKYFv8+OUt
	X5b1JNzE64rGoUap+wsGPCeP9xHe4JAFimhwBL0q/0Fx+aUzGb1GVm69raX4QH/Fa9DbQ3mfPe8L8
	PrOJWrIPqYLK4dqoykOqjwA4sx9XlZvK2qtLCDN/xrQf9uYIBDhkH2/Ji0lw5xa65COJFAGdZFyMN
	EQj+Z9lWDa+Rur0bgLap0/KTbfN7SVYxGEQ62rlUeGS/tlFwE6Djw99kvHDD6NeFgcfymMrOkPzU+
	Wu2X/V5g==;
Received: from mailer.gwdg.de ([134.76.10.26]:44606)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xffsX-008Ngh-0o;
	Mon, 21 Dec 2026 17:04:49 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xffsX-00000000CmP-0sIq;
	Mon, 21 Dec 2026 17:04:49 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 17:04:48 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <pbonzini@redhat.com>, <seanjc@google.com>
CC: <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<amirmohammadeftekhar@gmail.com>
Subject: Re: [PATCH 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Mon, 21 Dec 2026 17:04:39 +0100
Message-ID: <20261221160439.2262126-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261220151450.601605-1-pbonzini@redhat.com>
References: <20261220151450.601605-1-pbonzini@redhat.com>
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
X-ClientProxiedBy: MBX19-FMZ-03.um.gwdg.de (10.108.142.62) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi Paolo,

Thanks.  A single patch makes sense, and so does moving the tests to
kvm-unit-tests.  Please go ahead with yours; I'll drop v2.

It overlaps with my v3 "KVM: nVMX: Add the activity-state cross-checks
VM-entry requires" (the STI/MOV-SS and wait-for-SIPI checks).  Should
yours replace v3, or should v3 go first with yours on top?  I'm happy to
rebase or drop v3, whichever is easier for you.

If the HLT part ends up under a Fixes: tag, Sashiko pointed at this one
on v2 and I think it's right:

  Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")

I'll run my selftest for the HLT cases against your patch, together with
the wait-for-SIPI ones, and send the results.

Thanks,
Amirmohammad
