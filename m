Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201313;
	b=LnoBCcLSHdZQm0u/jEYy5EOgNcJ+eGLEQFTqvbHNgxBQwMfbAwze8pwxwFmOoySghcwi
	 dfyoCRmr+BhMh1RS+EqEn9JY7VdpcgNjG5fVMqaapBgw3ZNXUhsg0TU90jawXMhAbiqN3
	 I016MA27zmn1iHjzaSr9EMeHa95kkuXBUPWvzGhk8z2KjoGckIVjY78D1xQ5saYwuYxVd
	 FhzMgoMRFqz7sywV3GlC8iB9AKCk94wB1Sm/1TisE++fJEoYPAhXc2IrfoejWM3yQ/SeU
	 8jJrcEtsc8+fVmBosioEfJ6AfDllyAjGcmHkPv54c/goKOF/89s44yLUhxPk08yd5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201313;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=Sghmt6rlZKN+mNQJK9hsX2oSQJrUkE1GTUTCLMkJLzA=;
	b=kacYBIBgjT0zaJoNfIMPaVTpqykqN0PMtb3RFeLkTLDLUWp7fkL5i97OQn9ixAWkb5rK
	 ToHhe9wuQxNPEwgESGV8Nu06d/FsWEvbd8dfDM7fvY803uJFGNKGkronJ1jZFpMLom+tH
	 v1ViqRSyJDEcAqx+v2N0pUyjbSz3ypKrlcxZjI3LAP64ujVY8t3zR2xZtvKlRmmV8Sx7P
	 wNN6IbZZoQWHT7gsg43ELDhgK+NnvDLqJEYxCPKqbajKk8cUeeFqEDAwlXUVLn5IlRwt9
	 8ekCij4ZOT/Hd2EDBPwZIAqSq7UJPXHfkYaMu5j+4oIelYdczZ24vMRXlgNIX/vKPlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=QaFiAYvz;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E4E606A693;
	Fri, 25 Dec 2026 12:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E4E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=QaFiAYvz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Sghmt6rlZKN+mNQJK9hsX2oSQJrUkE1GTUTCLMkJLzA=; b=QaFiAYvzTRudp0576MWZC19H1I
	CDSFwiSeP9U6p8JihHfgJdRUeaLov6lc9l1UAkxfDwdbNHB0R/Qo8gBQASl1wDy51kbvwerOQ/ARs
	kr+rhUFfptuXqgjWkcXf2YRb2LGoJnsKPabE1YmanyqVwnDUSUCMkqxcucIj3+DN6FBmfyc7W8OpF
	tmCzliglRY+FYcnb1DIEA88wwkO1WBvhIEsd+yP84/sen1RSaZsmcHG26wG4uA/5QvbyVvjhCNH3X
	M39+jEzq9lYiWqOKxS12xYAfDpiqlfCzbk+egeVNxU4U5yjGdS6f9Q7dqj6G4714vWkOItEFE9rcb
	e9kmzV6Q==;
Received: from mailer.gwdg.de ([134.76.10.26]:55301)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4Ix-009c0i-2F;
	Fri, 25 Dec 2026 13:21:51 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh4Ix-000000009jT-2jUn;
	Fri, 25 Dec 2026 13:21:51 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Fri, 25 Dec
 2026 13:21:51 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <seanjc@google.com>, <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, <hpa@zytor.com>
Subject: Re: [PATCH] KVM: SEV: Don't trip the kvm->lock assertion if VM creation fails
Date: Fri, 25 Dec 2026 13:21:44 +0100
Message-ID: <20261225122144.4176132-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-288188@kernel.org>
References: <sashiko-outbox-288188@kernel.org>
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

On Fri, Dec 25, 2026, sashiko-bot@kernel.org wrote:
> Can unconditional refcount_set(&kvm->users_count, 0) silently clobber an
> elevated refcount and drop the refcount-balance check here?

Yes, the diff in my last mail shouldn't have dropped the check.  If we go
that way, v2 will keep WARN_ON_ONCE(!refcount_dec_and_test()), just before
kvm_arch_destroy_vm() instead of after it.  That passes the same test (3/3),
and failing in kvm_arch_init_vm() is still fine, too.

The debugfs race itself isn't new, the WARN only reports it.  Sean, your
version would also close it, as kvm_debugfs_open() fails while users_count
is 0.  So I'd prefer yours, if there's a good way to handle s390.

Thanks,
Amirmohammad
