Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203756;
	b=2L7jAPGJfd6RwdDs0BaGcC8Z1jmO27/9ripul+OFCInzo3YmA/z8mTaX4iHgdv+t0SaN
	 2RqZ2w/xvUc0qo7/OCINxj/tgX71qDhOYW38Z2L1OxNMLhlMSLd1PSLuw0J9GPlU7bOHX
	 waZ5Tj4UblFd/DROeqbq7Ykpa8PiiiLcFUsK61uqRU14U9WAyvphevBe5mmz5tkBLNnEj
	 YjeE2OyRW9XX8mPIA8/leC7G/FCpNsIUQuW22/tNS1feIk0d1QjNr64j3ZD9hbfxFcGNU
	 1r+bpX12s04/1mrgMhJls0ZSlPLGTYAHJEXD5cdwe8HGAVjHriPXquGI6EN1ksyeUmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203756;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=TSR6Pe3yvygpADbt/QUZUKo8QeBHegu5zTL1oNjPEGM=;
	b=h8uLn//kiRWjp6hUhwOMKPmM9KCHINgnXtb+2jtHlOou1O5mkId4GPpUOl1gnkiEYx+Y
	 UVMJI5mci18TzmfBVmY+97uPVsdZBIlPUc0oiNjmPOmcoTWvP0c3zVvyXVRDhftOtiJwK
	 QoeiLOkBAg99Ca/xyvC0RnJpsl65Y4NrNjJbueVxJb/Da6cfeQPQxejvRwSLn/Pt2OUy3
	 ZFE6rKosTecCLLCjzQu023myWl7zKU1b/v428g9spDAPABzeb2PfqRr1uxBwSc2JL5ba5
	 pgYEKHuotUk3CQIU+l8WUIJDqSr79PYBMrsYRKCXbDfUVKDE0pH5rwmNzF1rx3X25NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Wj3VXfKT;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E801606A31A;
	Fri, 25 Dec 2026 13:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E801606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=Wj3VXfKT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=TSR6Pe3yvygpADbt/QUZUKo8QeBHegu5zTL1oNjPEGM=; b=Wj3VXfKTtaw1qQwJGy8JZpjOHa
	F0fB8OVPutDCbwc7aH/kpJb+EcEoe20d6bUweSGElTr1RTRhCSqb2h/pZn1w0w95T/v09/JO3IHQ1
	Lxv91HnwuZL8vFGxUiDMFN8zg68SZPxFTUIaVC5plXm51nvsXoUpWaVc9WfShG2Cv5d+uOiGbt8FC
	ANCtkjI2SZMpvswlT1HZGw1jbemxFMxWdP/wk9UEPPw4ec9Y/drZQTO0o4ikMtIV3psqiikBeXe/7
	2rU4pJxUCkM38IXMme1l+JfSlGnMs4YC7caKxzHac3RLo3+8ednfpu6eq9EwtXS4OTv/IRTwDj0iw
	zlCF9X9A==;
Received: from mailer.gwdg.de ([134.76.10.26]:55138)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4wI-009cIi-2U;
	Fri, 25 Dec 2026 14:02:30 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4wI-00000000D7K-30hu;
	Fri, 25 Dec 2026 14:02:30 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 14:02:24 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <sohil.mehta@intel.com>, <chao.gao@intel.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, <hpa@zytor.com>,
	<amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>
Subject: Re: [PATCH 0/3] KVM: nVMX: Don't lose INT1 and MTF events injected by L1
Date: Fri, 25 Dec 2026 14:02:13 +0100
Message-ID: <20261225130213.25812-1-amirmohammad.eftekhar@cispa.de>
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
X-ClientProxiedBy: mbx19-gwd-01.um.gwdg.de (10.108.142.50) To
 mbx19-gwd-01.um.gwdg.de (10.108.142.50)
X-Virus-Scanned: (clean) by clamav
X-Spam-Level: -

Hi,

one more thing: the INT1 half of this is already fixed by Sohil's series
from December 2, which I missed, sorry:

https://lore.kernel.org/all/20261202080224.4165883-3-sohil.mehta@intel.com

I'll drop patch 2.  v2 will only have the MTF fix and its test, that part
isn't in Sohil's series.

Thanks,
Amirmohammad
