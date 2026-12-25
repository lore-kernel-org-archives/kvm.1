Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.76.10.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196990;
	b=xNwkvqkL0mh5nb3iYxZx/U+A9C1N+931HZRd5F9/uZoozDeRDobFLAdKyGBw2At6dtVv
	 TRUxn+rnBrSZEtf4SSZCvvF/WPFWFvCxcBy6EvxvX2OmDwlVuGDeTW9t+IDWfJ6QmbsFS
	 bCDGzpJeFJTBsv9N41zSO4O+2b8mMbqdsdFVtptRDg2XktnGHAooidDQ7CMhjGa85TnBq
	 hqNd+bYChE1ehAcJ1zq1QMRaaklfH2HfU9pdd5KtqaUHcIy8O6W11yB3eJjOoZ3p4M34L
	 VSca125NB7EomKVrr0QgNU/0Tw7mGg1YR1gzRZ7pu4KxKgnMQhF/RG+Mpf9EV3kQdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196990;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Virus-Scanned:X-Spam-Level;
	bh=JCGBFqQQVgen6+iharacwWLjlKXH+MJYrNKVz8BfVDo=;
	b=xZFL4cdv7Qz+0ldVKzMiy0KAMF3Ls/GTMdOLZgGLISVN/IaPnOiqZOnuNS9lBrHVkPOr
	 jf4MYEwgPTcQdLyu3AkCT7XYFiQkqIFtR2Jnp4zXBhCSVH2N/gh/ualqdgGL8jsgcEzEx
	 oVwcDQqrHz2afo9P0eCBjs2b/caJL5T2wIUs6jrUvfIQP6FNOKa1+7WnZi3BCUvhb617X
	 thh0Q969rPc5f98vagTh0TFePNcEjJzgyfDk56oidKOlvxy809SOzxytrNUZQqIhCwu+U
	 SP7kfxMFp92Ie3XKmKHGwoW2gARZ2XRabISDNoii3W0iEhZcKBPdgy076VRnXKRCxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cispa.de;
	spf=pass smtp.mailfrom=cispa.de;
	dkim=pass header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MjnixQ6r;
	arc=none smtp.remote-ip=134.76.10.21
Received: from mx-2023-1.gwdg.de (mx-2023-1.gwdg.de [134.76.10.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8810C606A33D;
	Fri, 25 Dec 2026 11:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8810C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cispa.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cispa.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cispa.de header.i=@cispa.de header.a=rsa-sha256 header.s=2023-rsa header.b=MjnixQ6r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cispa.de;
	s=2023-rsa; h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=JCGBFqQQVgen6+iharacwWLjlKXH+MJYrNKVz8BfVDo=; b=MjnixQ6rjaxQII/6aAG1WSGzyo
	hx8SnprO06C7uqUDR1uferN+tx3wKza8WtFjbpBRdg0Tv8gnnGBgVpF5J34F05qcCHO5FZAtPyrYh
	uUttqvCutCrJEI0TgqVzw/HnRJp0TgwNkhAPQ5QXBhiYoRWPPpgd8EeVu0P7rLlOMj26Dg0Sge/VC
	SvDilPxmaT7TMLs2Zp63kRkozDAIJUx+jo4B2X1wZUntoGR3wVojom5lUpTJnfA3LbEHjkkMkGGQa
	SJjZrnXSUrX30/c02qjTdlk7w0iVB0Sr7eqrLw8mfQbM8JgER1nwop8e98c+VdLJ4U2MJN6EZTFLu
	TRgoTjyQ==;
Received: from mailer.gwdg.de ([134.76.10.26]:47611)
	by mailer.gwdg.de with esmtp (GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3BD-009bUS-36;
	Fri, 25 Dec 2026 12:09:47 +0100
Received: from mbx19-gwd-01.um.gwdg.de ([10.108.142.50] helo=email.gwdg.de)
	by mailer.gwdg.de with esmtps (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256:secp384r1)
	(GWDG Mailer)
	(envelope-from <amirmohammad.eftekhar@cispa.de>)
	id 1xh3BD-000000001Qo-3rfw;
	Fri, 25 Dec 2026 12:09:47 +0100
Received: from localhost (10.250.9.200) by mbx19-gwd-01.um.gwdg.de
 (10.108.142.50) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 25 Dec
 2026 12:09:47 +0100
From: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>
To: <pbonzini@redhat.com>
CC: <amirmohammad.eftekhar@cispa.de>, <amirmohammadeftekhar@gmail.com>,
	<seanjc@google.com>, <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] KVM: nVMX: Missing VM-Entry checks for the HLT activity state
Date: Fri, 25 Dec 2026 12:09:35 +0100
Message-ID: <20261225110935.4097686-1-amirmohammad.eftekhar@cispa.de>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221183653.204507-1-pbonzini@redhat.com>
References: <20261221183653.204507-1-pbonzini@redhat.com>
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

On Mon, Dec 21, 2026, Paolo Bonzini wrote:
> I think I'll do a single patch, it's not large and it's a single section
> of the manual.

Sounds good, please consider my v3 and the HLT v2 dropped.

As promised, I tested your patch from the 20th, on kvm-x86/next
692aec42b449, in a VM on an i7-1355U.  I went through 25 combinations of
activity state, interruptibility state and injected event.  Without the
patch, KVM lets L1 enter L2 in 7 of them although it shouldn't:

  HLT with STI blocking
  HLT with MOV SS blocking
  HLT with SS.DPL=3
  HLT with an injected #UD
  wait-for-SIPI with STI blocking
  wait-for-SIPI with an injected NMI
  wait-for-SIPI with an injected #DB

With the patch all of them fail with "invalid guest state", and everything
that is legal still works, i.e. HLT with an NMI, an external interrupt,
#DB, #MC or a pending MTF.  Restoring an L2 that has executed HLT after L1
injected a #UD works, too, so the nested_run_pending check does its job.

I found one problem.  If userspace clears VMX_MISC_ACTIVITY_HLT in
IA32_VMX_MISC, KVM_SET_NESTED_STATE now fails with -EINVAL if L2 is halted.
L2 doesn't need the bit for that, it's enough that L1 doesn't intercept
HLT, and then sync_vmcs02_to_vmcs12() saves GUEST_ACTIVITY_HLT no matter
what's in the MSR.  Without the patch the restore works.  Doing that check
only for a pending VM-Entry fixes it for me:

-		    CC(!(misc & VMX_MISC_ACTIVITY_HLT)) ||
+		    CC(vcpu->arch.nested_run_pending && !(misc & VMX_MISC_ACTIVITY_HLT)) ||

And a nit: two of the "return -EINVAL" have no CC(), the one for the
shutdown state and the one for an event injected in wait-for-SIPI, so the
kvm_nested_vmenter_failed tracepoint doesn't give a reason for them.

With the change above:

Tested-by: Amirmohammad Eftekhar <amirmohammad.eftekhar@cispa.de>

If you haven't started on the kvm-unit-tests part yet, I can turn my table
into a patch for vmx_tests.c.

Thanks,
Amirmohammad
