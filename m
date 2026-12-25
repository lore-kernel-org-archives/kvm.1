Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196932;
	b=yFUhmsxovCwYPyScC/hmK7ASE58oWjpHFPcgiiFwN6HN4WcRTesdZj7c+v6Uwx8QP1Xh
	 EijyDxeaCsiTib2S0b0cX4E1OonXJKrHe0Rmu5bOL/VgHRARCSjw5B09maRGAMgaOacE0
	 nfD5tBBbsLvG/xQQHPSBTCbTXwZsOUgbOVCDeaRulRFGpqqBKb2uZZS9A+bTbVEopWEMi
	 cc+XNCpj470/Z7ijiH4N5SwPaSvLS/85TXruVcdVyBgfdRZJXe8W44Biym8iTb+u4Ihuj
	 fdb21g/Lm3ri7iHNKax50k/UhitUSk8g37FcVbhg416EwPULV9K7R3FSS+Kn7Uec0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=z0RmcJLR9eeCXYUSNpoKRORsiPh5ZmTBnutp0urP23M=;
	b=HgMHxb2V2Ssviy5VNCbRrNbjL/ih7sho2H43K7tHr9Pc9oPRJZJezl1LNY+BYP3oeL+S
	 oVDpXOSELwR/oWIVhH43pwmMhF1Ob6cOTAaDsYeR7MqwPT/SgjkgDTo+tNr/70OY9Qu9e
	 TjvGdbxW7Nk9AVtIJwhBNh9he01xuwyVevtquEvf0WPvg/+/JAJ0go/LSPODLp0+881Ac
	 vXgJ9zMbVKoptJCMNBAFAukNuZ2QetazbP3chmNFP3U73KBo38300/ME8FP77Ow2V35VE
	 zGxBeRZZWvj1DZoFKMUXDuhNcPrXZz5LFc8eXOWY4uythi+HF67qrXOpTro0X4sFCJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=V1r19tEW;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C15606A31A;
	Fri, 25 Dec 2026 11:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=V1r19tEW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=z0RmcJLR9eeCXYUSNpoKRORsiPh5ZmTBnutp0urP23M=; b=V1r19tEWNFp7rrQI9qquOyfi8A
	nfYwWhHnWkyukz11ipLeXaC6k7vkzeQJG4dT6k5DSK+XzVy3Jm139dovXOpk6mjAsOcablQKx1l0I
	4aiXWiwRf5nZtjsYVBZFhUZBK51FRcvdQVLqxIXRLtE9A5dNJYQZS5erxiyzomb70iagEpL4XK1WP
	9p8hLR/c6m9D31NKbmgddwSpAgH3bMbWDLfXlPc/S6ztc/Nj/YSwqhMHLA+GeeOMFG3A2V/ruhOrm
	XTELMYiFJknw+jTNE5qOkwCy+FxnasXKS2tqZKBc95QBvo6j6esg2f4HfWA5SHq2BBys7ces+j+8c
	ihZCcqpQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:56224)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3AF-009bTc-0E;
	Fri, 25 Dec 2026 12:08:47 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3AE-000000001K5-48RS;
	Fri, 25 Dec 2026 12:08:47 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 12:08:46 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>
Subject: Re: [PATCH 0/3] KVM: nVMX: Fix nested PML-full when KVM emulates L2's write
Date: Fri, 25 Dec 2026 12:08:39 +0100
Message-ID: <20261225110839.4096895-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094751.4022948-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: MBX19-SUB-04.um.gwdg.de (10.108.142.69) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

I forgot to sign off on the patches, sorry.  Sashiko also found a few
problems in the selftest, I'll fix those in v2 after the holidays.
Patches 1 and 2 won't change.

For all three patches:

Signed-off-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
