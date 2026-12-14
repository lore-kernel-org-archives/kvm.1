Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232133;
	b=TkpTVKcAakHVHk20NvvmIlUzVL5ZIc9fDVsD/lSKd+bIogV16kZGpwbnbZS7Bg+piYoQ
	 gv8jiXe9kbzJLkEdeNb+kOAvyvtnRUKRfIjSAa8UIpwKnXJhiMWZkjwlrtHeF698mD6PT
	 MZHQBTTFiJUndoRz5rS7319GDDZKLhl0e/M1S+xpaRHV+augs4nZIhGdMXwhKRQAsJHvt
	 C5COMW6NKovmDVCEP3zgZ0P5LaT4V0xUfcLECPzESs8hEO4pQedY8dcHeA5KVdkOkrBMY
	 M53rhvEl2GUrhnzePhGRdn0Qf2avxR10oBmNiSuZl7lH15pzwZQzCM/rBVR09qvy7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232133;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mMm00y1ER5p8BCdHCmxdGhah7V61SpZkc+Hd9Uhh1gs=;
	b=p5bt2Go/3YCmfFxMH2C1MAXvwAgcB/VIhXALTwZXC/FJvp4ZJRGryQeCV7EurDitVTyV
	 1FbHGEoUs7S2QpcyTUmFlCiuk6ibS0pHoeOZDJ0Q0er1OFE8tKf+mVDsUJ3c6bgPLmPLA
	 wVYTo+eZpU6X+2D5MG+wuL59aJ90lyejnX7C0gdaqcU48LmPhKxZuQ1V5UJXVeQM3D1kw
	 LB8d2sitEPr3yG44N0P5/iBo3+W7kzvmDwEqirM6E0REBOj1wJXMJOoU1AGYJSQacTehq
	 tUuZAwkGw7i/shb4n0SNfJYJyvbE3OwgeAN6JH8Vr62+H/4kyBPdXLENUNicVOSFE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=dB50QkcH;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A4B606A32C;
	Mon, 14 Dec 2026 07:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=dB50QkcH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1797232128; x=1797491328;
	bh=mMm00y1ER5p8BCdHCmxdGhah7V61SpZkc+Hd9Uhh1gs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=dB50QkcHKyAZhoQ9FEBGKzJP8fVb5Jzmjyq4JwO9IGFzji+HWloag7eC8jmSnTIe/
	 W+l+PqXp+UqBQhRUnc6IwbLnJYmBewnJlGSsRDB/uCf96e4/KKMOGks9LM/FlX3Bya
	 Qwz2TspkLndBwteVz5bx9zz8pMjxClWjYv5MRzZjtFW6JlLKzgHqy/p5QfHOlY8Cu/
	 lUUHzDKlvNs/zYLIOMYVf9O9uWJqR1vB2qGDAwS4Ncs9sJpbKxxGdLFjPF6CPxUAee
	 nH2snIoUIQA0Lp6/4oivc6hFfOCd6XcBbP3zfdVx/QFMSVuSUOZazbvGVUT3jpYeBm
	 DNCUC0Pjd6DSQ==
X-Pm-Submission-Id: 4jnrr83XwBz1DDLh
From: =?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
To: Paolo Bonzini <pbonzini@redhat.com>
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
	Panayotis Katsaloulis <panayotis@panayotis.com>,
	=?UTF-8?q?Dennis=20Reu=C3=9Fwig?= <dennis@reusswig.codes>
Subject: Re: [PATCH 05/10] KVM: nVMX: Shadow supervisor shadow-stack control of nested EPT
Date: Mon, 14 Dec 2026 08:08:31 +0100
Message-ID: <20261214070831.115-1-dennis@reusswig.codes>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211181122.1179653-1-pbonzini@redhat.com>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes> <20261204-nested-sss-v1-5-57de06f58b2b@reusswig.codes> <20261211181122.1179653-1-pbonzini@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Paolo,

Thanks for the review and the sketch.  That is much cleaner than
walker->sss_access.  The points apply to v2 as well [1], which only
added an ept_sss parameter to gpte_sss_access(), so that sync_spte()
and prefetch_gpte() use the setting of the shadow page.

> walker->sss_access was already initialized and the only difference
> is dirty == false; so is this the same as
>
> 	if (PT_HAVE_ACCESSED_DIRTY(w) && !(gpte & PT_GUEST_DIRTY_MASK))
> 		walker->sss_access = 0;
>
> ?

Yes, the dirty parameter is not needed.

> If so, perhaps you can start by simplifying protect_clean_gpte's gross
> bit manipulation and inlining it:

Will do, as a separate patch first.  prefetch_gpte() and sync_spte()
call protect_clean_gpte() too.  Those two will share a small helper for
the access of a leaf gPTE in a shadow page.

> In general, it would be better if possible to drop walker->sss_access and
> gpte_sss_access().

Agreed.  For v3:

- permission_fault() and update_permission_bitmask() use the KVM_PF_*
  index, first as a patch without functional change.  fmt->permissions
  becomes u32 with 32 entries when KVM_PF_SS_MASK is added.
- ACC_EPT_SSS_MASK becomes ACC_SSS_MASK and is part of pte_access, so
  walker->sss_access and gpte_sss_access() go away.

Two details will differ from the sketch:

Bit 60 is only defined in the leaf, so it cannot come from the
accumulated pte_access that the walker passes to gpte_access().  A
leaf_gpte_access(ept_sss, pt_access, gpte) on top of gpte_access() will
set ACC_SSS_MASK instead, for the walker, sync_spte() and
prefetch_gpte().  It also checks EPTP bit 7, so that SPTEs only get bit
60, and are handled like writable SPTEs, if L1 enabled the control.

A supervisor shadow-stack push has PFERR_WRITE set, but with EPTP bit 7
the write bit of the leaf does not matter.  leaf_gpte_access() only
sets ACC_SSS_MASK if all non-leaf entries are writable.  So for those
indexes sssf will replace wf:

	sssf = ~sss | ~r;
	wf = 0;

Does that match what you had in mind?

On the AI question: I mainly used Claude Opus 5.5 (Medium), as a kind
of personal assistant.  I know the VMX and SVM side well, but I am
completely new to KVM and to the Linux kernel.  So I used it to guide
me around, to find where everything is and to see how things interact
with one another.

I wrote most of the code myself, and the AI then corrected, formatted
or moved it.  The same goes for the patch descriptions.  I tried to
keep my first submission as human-made as makes sense in the day and
age we live in.

As a side note, when I went over your review points with Claude Fable
5.2, it agreed that this is how it should have been done from the
beginning.  It only said so after it had seen your review though, so
the bastion still stands. :)

Thanks,
Dennis

[1] https://lore.kernel.org/r/20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes
