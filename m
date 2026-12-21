Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879713;
	b=jBZRevm3tEWVJySRrjnh6zc/+JyOpUicrOdaYIi1gbgawc5RIFihYbWs8KiFAi9UE2Z0
	 NBcvcVMvZLEne9wpvYAiSOK86d6eupbSIkFBeaLVDJahFbk8D0uOvRoMfRYR/tu/v43a8
	 qlxxtLi2/Sdstras1/b7Ptdjw7RfMQ2mQ2L5zd4E7ecDcuWmfeVbteSmi08f+BnvH/QKB
	 GUQi1RY1uFUT6hBp6W39ZnaXx7NQmpzw1NBs/j79S0MZDd4t0aQaajJDMkCntQO5Ex/Wh
	 dDV10Dnceq3uEiLbwFJuKcsVK9R/XzsGwHnrgfGemk1JJBpqX8aAt+B7KxUCh7iRdnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879713;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=5MYjumM7hud6Hyp/LIgYK/0y2wNY8APJeCjyO5MhmaM=;
	b=wOIFYP6kW4kh0gSrp15D8I5P23ZEQ5HvZQIvoB1OlA9yaOIb/dUzvkzkBtez/XkNFR1m
	 jmnBunKXWuXlhNRhQmfvCBoymSiEb5RhGmLPSTsu/OsbxIQGnvLcwo3sbcXml78plxEZK
	 Izm+dbp2pRalpexCIjTA8bdw0HyHjI5mJs77YxkMRkk9OSeeCVK8QWHjms9yC+Of5dUmN
	 Hr9fkvJzorj73krFTnVDZn3NJkQFcq4hh36VEUlWBjXyBLxf9y45fMZ4XxaJagjj+PWS/
	 xumHFH5NXW7oIXTSLiE+W+dx8VGLXNiCvVRL69Lyi1+d94fGCFlYjqqVotDo5twTrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TeBrzHN5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1A8606BA5D
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 19:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1A8606BA5D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TeBrzHN5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797879711;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=5MYjumM7hud6Hyp/LIgYK/0y2wNY8APJeCjyO5MhmaM=;
	b=TeBrzHN5fasGgQyYW+QVXxm7fbXwEXxoLd+GnpezmUDdysEa/sxXActtaKHb0ebRRkhjIk
	afDZE+4Q4lFh2IOm1IUwpLO4Ay2sOuMAZfbiAYhOH77tKMjg5Pn39kw3R8t5xtATwhEdHS
	uDjyRM/p576S++aMfMmZNmGtJ5oBn8Q=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-176-ZziGhRoaMiOxr6csywawhA-1; Mon,
 21 Dec 2026 19:01:47 +0000
X-MC-Unique: ZziGhRoaMiOxr6csywawhA-1
X-Mimecast-MFC-AGG-ID: ZziGhRoaMiOxr6csywawhA_1797879705
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8E22118004FE;
	Mon, 21 Dec 2026 19:01:45 +0000 (UTC)
Received: from [100.90.222.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 984D9420;
	Mon, 21 Dec 2026 19:01:44 +0000 (UTC)
Message-ID: <fe852e0c-2969-4f60-9f90-a49e46a62447@redhat.com>
Date: Mon, 21 Dec 2026 20:01:43 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] KVM: Uaccess hardening for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042525.65520-1-seanjc@google.com>
 <20261216042525.65520-7-seanjc@google.com>
 <CABgObfYcFxejfqmJ7WT457b5_iLgFNqKggrEBe9_fLmeCKZYYg@mail.gmail.com>
 <aylmoP_8pokydSvB@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Content-Language: en-US
Autocrypt: addr=pbonzini@redhat.com; keydata=
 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
In-Reply-To: <aylmoP_8pokydSvB@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/21/26 18:49, Sean Christopherson wrote:
> On Fri, Dec 18, 2026, Paolo Bonzini wrote:
>> On Wed, Dec 16, 2026 at 5:25 AM Sean Christopherson <seanjc@google.com> wrote:
>>>
>>> Fix the underlying bugs/messes that contributed to the now-fixed bugs where KVM
>>> would perform uaccesses using the wrong address space, and add more hardening
>>> to try and prevent such bugs from being introduced in the future.
>>>
>>> This will conflict with Linus' tree (KVM fixes that already landed).  The
>>> resolution from linux-next is right (or both Mark and I got it wrong; hopefully
>>> it's the former).
>>>
>>> https://lore.kernel.org/all/axbN3eKahCVhnErQ@sirena.org.uk
>>>
>>> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:
>>>
>>>    Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>>>
>>> are available in the Git repository at:
>>>
>>>    https://github.com/kvm-x86/linux.git tags/kvm-x86-uaccess-7.5
>>>
>>> for you to fetch changes up to 26efe7b31b60aca005a6bfef37b494820f675ea7:
>>>
>>>    KVM: x86: Rename __x86_set_memory_region() => x86_set_internal_memslot() (2026-12-03 08:39:15 -0800)
>>
>> Pulled, thanks.
> 
> The resolution in kvm/queue is wrong.  Looks like you clobbered the changes from:
> 
>    fca5e4804655 ("KVM: Set mn_active_invalidate_count when the VM's mm is released")
>    fd00a80aa395 ("KVM: WARN if there are in-flight memslot updates when a VM's process exits")

Yes, I did.  It is fixed now (generally I do check against linux-next 
after finishing the pulls, but this time I just wanted to get a test 
kernel and it was late on Friday...).

Paolo

> E.g. this is what's sitting in kvm/queue
> 
> 	/*
> 	 * Sanity check KVM's tracking and internal use of start()+end(), e.g.
> 	 * to detect a unpaired start() or end().  KVM increments the count in
> 	 * kvm_mmu_notifier_release(), so the count must be at least 1; and
> 	 * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
> 	 * its MMU notifier between kvm_mmu_invalidate_range_start() and
> 	 * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
> 	 * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
> 	 */
> 	WARN_ON_ONCE(rcuwait_active(&kvm->mn_memslots_update_rcuwait));
> 	if (kvm->mn_active_invalidate_count)
> 		kvm->mn_active_invalidate_count = 0;
> 	else
> 		WARN_ON_ONCE(kvm->mmu_invalidate_in_progress);
> 	kvm_destroy_memslots(kvm);
> 
> Versus what's in linux-next (and what I expected):
> 
>          /*
>           * Sanity check KVM's tracking and internal use of start()+end(), e.g.
>           * to detect a unpaired start() or end().  KVM increments the count in
>           * kvm_mmu_notifier_release(), so the count must be at least 1; and
>           * if kvm->mmu_invalidate_in_progress is set, then KVM unregistered
>           * its MMU notifier between kvm_mmu_invalidate_range_start() and
>           * kvm_mmu_invalidate_range_end(), so kvm->mn_active_invalidate_count must
>           * have been elevated further by kvm_mmu_notifier_invalidate_range_start().
>           */
>          WARN_ON_ONCE(kvm->mn_active_invalidate_count < 1 + !!kvm->mmu_invalidate_in_progress);
> 
>          /*
>           * Squash the invalidate count so that arch code can update memslots
>           * as part of VM destruction.
>           *
>           * TODO: Drop this once KVM x86 no longer relies on setting internal
>           *       memslots to munmap() the corresponding VMAs.
>           */
>          kvm->mn_active_invalidate_count = 0;
>          kvm_destroy_memslots(kvm);

