Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242948;
	b=fUBKkpkgjDP9YwSVU/7QbnTF8HLj0XMGGtFAn4O25Uoi5B9R4Zdh75thLXlxEwq2tfam
	 /zgXZCoIobrvHLzfp+jtlUojP7lMznzcyVoIQvGHOMd/44x5C3raJ69hJ2DRNSu/rSexc
	 Tv/Ug8MMB2dSBp49VxD86EMpRLvVKs6TqetjR16ZrLDKD5dgbs7cCSGhUXJXVPBfXouF0
	 07W76cfn1rcnyVZhfo2PBurqvFahYBSVhr+8uryCP4DO/EL7CljPiMmnJ7+2DE2Z55bGb
	 6MyNV/HewdUAfq3DyIa/Lp/bbgpA65veIOhPFml/15ZBwIqyTvxO59+rC9nUyQ+21VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242948;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=IoXsg3WZe22nF9TaP6/yIja9KR88dovhn8+TbD2Fe7I=;
	b=hcRb3mOkLTepHqVQ6vI39PxVMGxpTp9e4JC+OvyQRQFjdDFvQjqVN5F3WXmz4o4gpJHW
	 VIirAQTmwmj1PsAR+mY9wXjPSHAc+ZVIj9xUftoPF6ftiZWw7JjhRNyMGirc4L0TA4W02
	 Rl3V+pl0i6OkzBStlBNOSmUR6BKSAvxTsfeVeFdgkCrw0woKP1bJOnTbkojI3TvWjlMhA
	 qzMLv92JV4tAp/4aYDzM6BqTMerlvKuo1fqa0fGS/rzE1BbAsazuVAk1yrYRf95kXNsFc
	 rkL42VrCm4YLRHwCfRgJDCiRfhzzLYMiVwhm7nAY9sH4uy36cLWHdgn+mlyirBi8TSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b6NItwqs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11605606A32D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 10:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11605606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b6NItwqs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797242948;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IoXsg3WZe22nF9TaP6/yIja9KR88dovhn8+TbD2Fe7I=;
	b=b6NItwqs6mbQaRobgxbtrXNYpUo9r3UNWQAUCZRuKCGKsAxXu+uFQuj1gMY309xPc2ofoq
	ujJjOcM8qSbwTDonsyGazeFe2nnBkiBUzSA2YlhX+N44N8M47e+k1ZdqaDGZW9oAHCf3Je
	iobmX/Ks+Qzv9OipPjnlMKl8l2pzFU0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-590-a52rHjdEPfa8YnuEd-3SRg-1; Mon,
 14 Dec 2026 10:09:02 +0000
X-MC-Unique: a52rHjdEPfa8YnuEd-3SRg-1
X-Mimecast-MFC-AGG-ID: a52rHjdEPfa8YnuEd-3SRg_1797242939
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CEDC419560B3;
	Mon, 14 Dec 2026 10:08:58 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id BE2141800257;
	Mon, 14 Dec 2026 10:08:52 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Cc: Sean Christopherson <seanjc@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jon Kohler <jon@nutanix.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Chao Gao <chao.gao@intel.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Panayotis Katsaloulis <panayotis@panayotis.com>
Subject: Re: [PATCH 05/10] KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
Date: Mon, 14 Dec 2026 11:08:49 +0100
Message-ID: <20261214100850.34619-1-pbonzini@redhat.com>
In-Reply-To: <20261214070831.115-1-dennis@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-5-57de06f58b2b@reusswig.codes> <20261211181122.1179653-1-pbonzini@redhat.com> <20261214070831.115-1-dennis@reusswig.codes>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Mon, 14 Dec 2026 08:08:31 +0100, Dennis Reußwig wrote:
>> If so, perhaps you can start by simplifying protect_clean_gpte's gross
>> bit manipulation and inlining it:
>
> Will do, as a separate patch first.  prefetch_gpte() and sync_spte()
> call protect_clean_gpte() too.  Those two will share a small helper for
> the access of a leaf gPTE in a shadow page.

Sure.

>> In general, it would be better if possible to drop walker->sss_access and
>> gpte_sss_access().
>
> Agreed.  For v3:
>
> - permission_fault() and update_permission_bitmask() use the KVM_PF_*
>   index, first as a patch without functional change.  fmt->permissions
>   becomes u32 with 32 entries when KVM_PF_SS_MASK is added.
> - ACC_EPT_SSS_MASK becomes ACC_SSS_MASK and is part of pte_access, so
>   walker->sss_access and gpte_sss_access() go away.
>
> Two details will differ from the sketch:
>
> Bit 60 is only defined in the leaf, so it cannot come from the
> accumulated pte_access that the walker passes to gpte_access().  A
> leaf_gpte_access(ept_sss, pt_access, gpte) on top of gpte_access() will
> set ACC_SSS_MASK instead, for the walker, sync_spte() and
> prefetch_gpte().  It also checks EPTP bit 7, so that SPTEs only get bit
> 60, and are handled like writable SPTEs, if L1 enabled the control.

If you have to pass ept_sss, you might as well pass the whole worker as
in FNAME(is_present_gpte).  Whether to put it in paging_tmpl.h is up to
you, but if you do so the PTTYPE != PTTYPE_EPT case might enjoy some
dead code elimination?

> A supervisor shadow-stack push has PFERR_WRITE set, but with EPTP bit 7
> the write bit of the leaf does not matter.  leaf_gpte_access() only
> sets ACC_SSS_MASK if all non-leaf entries are writable.  So for those
> indexes sssf will replace wf:
>
> 	sssf = ~sss | ~r;
> 	wf = 0;
>
> Does that match what you had in mind?

Yeah, I obviously glossed onto most of the details.  Thanks for filling
those out.

> On the AI question: I mainly used Claude Opus 5.5 (Medium), as a kind
> of personal assistant.  I know the VMX and SVM side well, but I am
> completely new to KVM and to the Linux kernel.  So I used it to guide
> me around, to find where everything is and to see how things interact
> with one another.

That was indeed my guess as well!  I will review v3 once it's ready.

Regards,

Paolo

> I wrote most of the code myself, and the AI then corrected, formatted
> or moved it.  The same goes for the patch descriptions.  I tried to
> keep my first submission as human-made as makes sense in the day and
> age we live in.
>
> As a side note, when I went over your review points with Claude Fable
> 5.2, it agreed that this is how it should have been done from the
> beginning.  It only said so after it had seen your review though, so
> the bastion still stands. :)

