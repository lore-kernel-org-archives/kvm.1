Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196964;
	b=PIRfPWrsm1T4zKU5lPyxE3J/7J5NO7AlHqf5pehXOBWScRso/5htjN8LhAwZIuUP9YWo
	 ohP9yiEXPsDatFNikgMyS+JqpVzCF7XAXI8p2wb1IPLc5g/WUG/74e0dVO0/z+xeU3w76
	 tGWtaKBgoSu3AUdMGLvLFPD7Ncti6PL9X6PBZTIsKl4ZDfa9kcodtYICHNvvNxtUWN4xm
	 VGvSnYrJ0T6VPv0t5oC7K/sHCI9PmZj4gqyBh5VHhHLKr0ylAyFuoo/SKYN6MnfnEBNSr
	 7Cf31Nm3o6D0PQgATPiC6fv92hlLJSCH4z6Cf8t8hHiV1gtgBkB8AYACxTHgzPR54Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196964;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=ALLjOobjcuVfdASpM1KHu5Tt/8fBhULGGlPjqYxRmZI=;
	b=Utewxipg5J8D7l5bBREvX6KO2U+dHa4wTq4Z7edzoGNjluXDA5EWFUy5NV4f29QamSbK
	 Ux8V3Pw5L4+XYScXmRa0FAQFf/7AJkH3Zst/uFArGMv5deRCGpDD31sZS33HY0gL2oHGR
	 3mkAsm/rtCn1ntURqjdyIzEYk/LAgeMfuExPsWqmcuYZcOGg3cc8J6rjy+Rj1/pqdQaLF
	 /ShLzfG3UoubE/+WO2g3jleNdZ+L7TxvQlMUvcXueepf9M+x5Jr6pkFJAeU/UIB1WrRZq
	 UOKllXjnasPcpfOUwLJ+y4h3C8vVTdbjnTL9XUyvskQbW9L9miyhe27/notLNNDaTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="qdu/6Nbf";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D223606A33E;
	Fri, 25 Dec 2026 11:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D223606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=qdu/6Nbf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=ALLjOobjcuVfdASpM1KHu5Tt/8fBhULGGlPjqYxRmZI=; b=qdu/6Nbf1YG1oxjRT4haKcRu2V
	CgHuZKPzLDzu5LB2pHy3XWVW8qC46hx38IzMxLNjCa8JVV7vKW0D38SnckcPq67QNiMsRdSwOpFRJ
	lJhaInl0ccP+mXJcXGy8j7XNfWfMc+ZOPOn7UWrVLHAF2O5xTdmXzGIKbKqL78WEcUByjNTZy6V3K
	OP+BPb61k/GyjgPxo1iiXAgxgWAYn8VxFixuq746JrnpZwJZoO2uMP/waRo8TAMKl3xA46FOWtg3d
	EJJrIADM8DDKY8bPXaXuurxYEwF8i6CfYyzCsbHZdENDAh5sWQMU8oRvO0sLGlNjxGeerOomeJbjj
	C+UiAk9g==;
Received: from mailer.gwdg.de ([134.76.10.26]:57965)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3An-009bTy-24;
	Fri, 25 Dec 2026 12:09:21 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3An-000000001Nx-2Rpo;
	Fri, 25 Dec 2026 12:09:21 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:09:21 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>
Subject: Re: [PATCH 0/3] KVM: nVMX: Don't lose INT1 and MTF events injected by L1
Date: Fri, 25 Dec 2026 12:09:03 +0100
Message-ID: <20261225110903.4097209-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
References: <20261225094123.4018057-1-amirmohammad.eftekhar@cispa.de>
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

please skip this version, I'll send a v2 after the holidays.  I forgot to
sign off on the patches, sorry, and Sashiko is right about a few things:

 - Patch 1 gets the priority of the MTF VM-Exit wrong if a #DB is pending as
   well.  v2 leaves the event in vmcs02 for the next VM-Enter, so that the
   CPU takes care of it.

 - Patch 2 has to look at the type of the event before the vector, as L1 can
   inject a privileged software exception with vector 3 or 4, too.  And
   KVM_GET_VCPU_EVENTS shouldn't report it, same as INT3 and INTO.

 - The selftest needs a check for MTF support.

Thanks,
Amirmohammad
