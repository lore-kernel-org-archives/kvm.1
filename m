Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197016;
	b=lb+uL14bfAPYSENYssSfjj/q1rUyMLBgokjUPiMfjtj9EdqFhtSCizn1u6lJ8mo9H6df
	 sFB8dYu95WZ5zOgUeNzzbkRVbW4Jy3kN/kAgKodwUY7gb7twBQIWhxoDKeDuiZZw5vanC
	 ZAoLiD9fbXQmv6aQJwB8xDxp5yRMiaR2UMRi5HhOtfW8eb6wInb/2jIkB8m3qyYjc/LHT
	 8kevFjxeK1WLtR3P9ay6V2GMYM61HIGmNXzzf64ncx4L+PW4bil6edzuWjAmjK8u+pDin
	 kzG4JnJGsMvHoxlNpy01+j1e0ilMc2nrSa0PLGVMrOIsups9C8xP8bhcfNGA1lAdWlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197016;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=2d+9QH3mAl2J/ANAKEFfBYG7d/wnGS8yhJ6e4TQN98k=;
	b=HcQ8hbJvhxmBwzw67On2pOtD7j0cgTks2Xj+KgE45Rn0YeyGL9TLY3vX3ZCYYtuUb9rm
	 MSTZNbsHW6o6DaYyDJQgDU/kBWUwilVpJAbOkEnIwEgLoXTJsPtIzjtTSk5LlAafDoLrR
	 9oWyhTJmYF2TxL5+0zKgu+qGgbhPyjj1y0TCClcxOp7sp8C7D5ac36Lbl4ewg+qMDUQYV
	 YWceumAEVyqzg6V60MxtqLJwnkxbKSBvpnOsfiCE+gtEpc2jWCTXbw7G1QNlU0SGMkx4o
	 pn4Cygt7b3gstocTwpo5YGZux8ir39mILt70zSJFe3D/T3oJ7PIB8AG0PBCOXpv273w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b="rQNpW/83";
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB32606A33E;
	Fri, 25 Dec 2026 11:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB32606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=rQNpW/83
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=2d+9QH3mAl2J/ANAKEFfBYG7d/wnGS8yhJ6e4TQN98k=; b=rQNpW/83VJOoE0MNX0RSEJxN/h
	IhL5sul/gRtvl11PIqd5yivKctad7SoEizKTut4aHOJyQzScynW06JwXPsninaWKsQBME/ohPIu5A
	LmboskL8mTIQLo+RKTfCFqycwwd/KRB7M57PcQhYG3eNMErLfPRMStFYfDx5MkEJUQsSLrpF/261M
	9lXhk1SpVspcgLnFdmgSN7sdfD4zk+GS5TJWo9KwE6+NyNKOUrz6tVpcbK+iuhPujEoZwf8EQ04tw
	7whMGi+apIMLB9n7QgNd6PJzi8mDShUaGzGlqZuin9Zfe+tVXNXfdoJeXa9H5akK4L6XCBPoSc2o/
	PXAT7fPA==;
Received: from mailer.gwdg.de ([134.76.10.26]:46455)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3Bd-009bUr-1C;
	Fri, 25 Dec 2026 12:10:13 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3Bd-000000001To-1MDX;
	Fri, 25 Dec 2026 12:10:13 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 12:10:12 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <hpa@zytor.com>, <jouyeol8739@gmail.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<seanjc@google.com>, <pbonzini@redhat.com>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<shuah@kernel.org>, <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <x86@kernel.org>
Subject: Re: [PATCH v2 2/2] KVM: selftests: Test the sregs round trip with CS.L=1 outside long mode
Date: Fri, 25 Dec 2026 12:09:48 +0100
Message-ID: <20261225110948.4097844-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <e297eaf4-c236-4a5a-8e95-6ca06847c433@zytor.com>
References: <e297eaf4-c236-4a5a-8e95-6ca06847c433@zytor.com>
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

On 2026-12-22, H. Peter Anvin wrote:
> On 2026-12-22 05:13, UYeol Jo wrote:
>> I noticed that l1_svm_code() sets CS.L but leaves CS.D clear. With
>> EFER.LMA clear, that gives L2 16-bit default operand and address sizes.
>> The in al, imm8 probe seems to work either way.
>>
>> Is there a specific reason to call out "32-bit" here, or would
>> "protected mode outside long mode" be more precise?

No reason, it's just wrong.  You're right, L2 runs with 16-bit defaults
there, and the same goes for the RSM case.  I'll use your wording in v3.

> It is probably only possible in *16-bit* mode, in fact; since CS.L = CS.D = 1
> is a prohibited combination (#GP). Thus, if CS.L = 1, then CS.D = 0 and the
> CPU is in 16-bit mode, not 32-bit mode.

I think that's only the case in long mode.  In the SDM, the #GP for a far
JMP or CALL depends on IA32_EFER.LMA=1, the VM-Entry check on CS.D applies
only if the guest will be in IA-32e mode, and the descriptor format says
that the L bit "is not used outside IA-32e mode".

I also tried it, on an i7-1355U (RSM) and on a Zen 4 (RSM and VMRUN).  With
CS.L=1 and EFER.LMA=0, "b8 78 56 34 12" loads 0x12345678 into EAX if CS.D=1,
i.e. it's 32-bit code, and with CS.D=0 the CPU decodes it as 16-bit code.

So both are possible, and v3 will test both.

Thanks,
Amirmohammad
