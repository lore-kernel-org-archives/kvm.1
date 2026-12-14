Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231063;
	b=Ri+XmiWSwJjGl1t5mblOAxZ1CEBdL+sHUMNR8NFed6ZM38ftuarOMv8c9vSkn/HOLSzu
	 gTX6aJpV1kZiP2116UpKqwX1CM6xI5rlk3kGwHX7Fk/uk93W8KCLPBpupSaJ2Yt333h3W
	 +KhJS/2tuLQsogJgpnZCLsc6cFmym3UncP73yJ1+uK8vruQ9Og4XZfQdCF2naArjHMC0x
	 b/OfVoF+RFTRgwjLiVr8ZoexNzujWAg9jbRaNps+pXfF3Si5fnDVXwfn+9q1NdN+Egpsc
	 cvhrHN5YKwTfFVIDGYPZE3cnTDNOLU9BV3pw4xDc4fFgP6x7UE6Rrzxij9zhyMoxj3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231063;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=U9rQX/W65xyc2FGFZhfkNKFN8OrikhpkeK814i4LYpk=;
	b=OesMPnSMkpdckf9XkNs+jTzVq9qjo6h8w7oeFTHYDehQ4cKUu8ESoiMX6+H7uZES+oa1
	 A4ziax6XDS2/zXmu627g7lzuD3DynNAh+XpTgKgDD8rxMAd4KV5JlbL0Oa0AM6HqIFWDv
	 xksRPu6Y7n1BdcNpUDqhbDoVOlnEvKRSioz8wT1dNiOHZLV5xGO0Z4tfWU/4l5zcZECLv
	 iG6LW6/EYWFjGcRheBbBYcbiRc/W9mDkxOi808cKUqYqFv2mJYqJsapA6wIopAcd1qLlB
	 mBFuhy+vN6ECCM9SkdK8KnUkMhDzFLu/BdTdMu9jxQCkPRCVgD3EQnGCrpChY+k4WuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WSlpQ02u;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hFfiAx8C;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D4A606A31D
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 06:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WSlpQ02u;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hFfiAx8C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797231061;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U9rQX/W65xyc2FGFZhfkNKFN8OrikhpkeK814i4LYpk=;
	b=WSlpQ02uaj0rt0YB1N8os4SgO2EBs6ctG4x7A9pcPtZ7uz5LNWy3Tz/2ObNNm5iBVzbFAZ
	jxRV5usU6DxjTVlgkLqCcD6T5Q1DX7oJ7RtAx48ku5qK4st7/NbwFjlnorvqF7RHfS3CPc
	KoLNK6bhm7Jat/qaI7weTR9aFatjfoM=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-sSK-vQM9PxiOusioU1R-MQ-1; Mon, 14 Dec 2026 06:51:00 +0000
X-MC-Unique: sSK-vQM9PxiOusioU1R-MQ-1
X-Mimecast-MFC-AGG-ID: sSK-vQM9PxiOusioU1R-MQ_1797231059
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso15070015ad.1
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 22:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797231059; x=1797835859; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U9rQX/W65xyc2FGFZhfkNKFN8OrikhpkeK814i4LYpk=;
        b=hFfiAx8C17lEz4jD267nlEXqyKk0WfbGV0VoLBZTaFY/MSBMtfrh4rzan0lo+l1Fg7
         4EwIz478O4zf48oOs2UY2Ib9/Tu3ZbshFJJYLYDizy4vql/wC86Tn2lorn57V2ZFRDT+
         zLU9KhCK9TqJl/TvcdXrU+KrDRkuoFwP7N6BEnjHFoX9aVxHOm/Qpmgp5GLn6LOcJgxu
         NRClp5XyZMo9EX18lX+VQ2GGWdl+u0x14fWjWySAjgoxKgc78KNxgqkTdppK5XtC57Pi
         6pbZ9e2i+CEtJMRJlaVcaFq+VE8Ziq2dJ1na/TzqXQ+KIAxrGJ5z9t3zouBD5sDnCFoU
         EuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231059; x=1797835859;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9rQX/W65xyc2FGFZhfkNKFN8OrikhpkeK814i4LYpk=;
        b=y4dmpWUZv+wvHQJrzZzl1SSPWB92IrDeblpgl3nDuR0ZXSfZ6JBN8+SyB961nq3Liq
         8cHk5ysFDyLqodIvQArYJS+uV0bjm1xnULbnsonhIm1uBjGqsBglUT7GUSo8k7Am3QMk
         AmQ2nXPGfTaqRMRqejQVSAP6dVbhuTf7VtNS98GJRe6u0GEbCAg0v/QVHVFpisg3qgBH
         jTymvndS4gmbwukK+HfvG5unFkQojZibZtJivL743EheSAOCCcw4rIkQi7SB0Dsm2s8N
         cNpWLx8jNI11Z4yARhgb2G/JGYWxDPzQO2rDh3OOZBLSWwsRv1IekHepaDbExoYjs3qz
         qeWQ==
X-Forwarded-Encrypted: i=1; AL+hErEvNXjyPkzMBtomSieSd3qV9wkLVtByMzHlId04FbT6RIVbUPxSaSfhiPit5dSCO0lB8gY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWRXoAYAOaqqw4QJfUEwVN+ijglbI4VEuulpCgXBp8gFn0jjXc
	VwjR7w+B1qk34kmNx9UaQSDt47leNWR3uEpmkR6qS7wnpvzO1tUcEHDKQPTUxeNaL/FEqSyRmp5
	C53aubbL6zXMUfP8e/ofTH8H9+5jF+oLV+thOd8Dh5EuwZglutkeYCg==
X-Gm-Gg: AZFdTZdSfQXYO+DyiVzXW+Q7f2PrKLrCEqac4QO9qrldHWWG06IpTkB067bFjMHuUK1
	pnyzDVn/F1828RZHZ+HrlMjh8zgUuPG2ixs71KR4R463dOYNu+nzrDV7eVzZplOGt5GGEAxEhRV
	n2Sq5XgsJA3Q+mKp7SgbEoluxmWlrFlYlTj5mtwWToJQBJ9y9agdHGAZalaJ+ROxeEhN7pPkOEI
	XtbCnl8TY52TZi8scM67xgzwK8aJ6KAXFv+fQulb2uzm+ISNLqfl15sChUUGYzeQdGur5i1jX+0
	xo7DfrLKlNCJsriTzrZ2Vyd9JY57DqgsPxnZ+WNzYPBwEqBRLDLyJ34Fk/kGsWlMnjYGCyTYxjJ
	+yfXEZ4G41ND9s3zCLffDIzmqg6qVcKd0T0I7c4vheVwKeyUtcAyy/VMwVViYRppx88IPqgOick
	XwOmgQA2h7Iem+5UuWcL+6qBKVng==
X-Received: by 2002:a17:90a:dfce:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b8e06278b1mr4401176a91.24.1797231058799;
        Sun, 13 Dec 2026 22:50:58 -0800 (PST)
X-Received: by 2002:a17:90a:dfce:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b8e06278b1mr4401159a91.24.1797231058234;
        Sun, 13 Dec 2026 22:50:58 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm15918878a91.8.2026.12.13.22.50.55
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 22:50:57 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
Date: Mon, 14 Dec 2026 12:20:43 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <9F461F7B-CD0B-4D42-B7DD-1BD55DD495D3@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)



> On 14 Dec 2026, at 12:18=E2=80=AFPM, Ani Sinha <anisinha@redhat.com> =
wrote:
>=20
>=20
>=20
> On Fri, 11 Dec 2026, Michael Roth wrote:
>=20
>> On Fri, Dec 11, 2026 at 01:05:34PM +0530, Ani Sinha wrote:
>>>=20
>>>=20
>>>> On 10 Dec 2026, at 11:29=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>>=20
>>>> On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
>>>>> Hi Michael,
>>>>=20
>>>> Hi Ani,
>>>>=20
>>>>>=20
>>>>>> On 9 Dec 2026, at 12:11=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>>>>=20
>>>>>> Currently the reset vector for APs (non-boot vCPUs) is scanned =
for (in
>>>>>> the OVMF firmware binary) in sev_es_save_reset_vector(), which =
saves the
>>>>>> result in the AP's VMSA structure, along with the vCPU's =
reset-time
>>>>>> register state. sev_es_set_reset_vector() will then later sync =
that
>>>>>> VMSA state to the actual vCPU state prior to launching the guest. =
So the
>>>>>> guest launches with the vCPUs in the expected reset state, and =
the
>>>>>> measurement of that register state as recorded by the host will =
match
>>>>>> the expected measurement based on the VMSA values.
>>>>>>=20
>>>>>> However, on confidential reset, the firmware will be reloaded and
>>>>>> re-scanned for the reset vector via sev_es_save_reset_vector(), =
which
>>>>>> will then be sync'd into the VMSA for the vCPU along with all the =
rest
>>>>>> of the vCPU registers. However, the vCPU will not be in a reset =
state at
>>>>>> this point, so stale register values from before the reset will =
be
>>>>>> stored into the VMSA. Then when sev_es_set_reset_vector() is =
called
>>>>>> later, these stale VMSA values will be synced back to the vCPU =
register
>>>>>> state prior to re-launching the guest. This causes the =
measurement to
>>>>>> potentially change after each reset, which is generally a fatal
>>>>>> situation for the guest owner.
>>>>>>=20
>>>>>> Fix this by 1) no longer relying on the VMSA to store the reset =
vector
>>>>>> and instead storing it in the sev-es-guest/sev-snp-guest object =
common
>>>>>> state, and 2) always doing an explicit reset of the vCPU before
>>>>>> initializing a fresh VMSA structure so that the VMSA will contain =
the
>>>>>> reset-time vCPU state just like it did for the boot-time launch =
of the
>>>>>> guest.
>>>>>>=20
>>>>>=20
>>>>> I can see what you are trying to do. I am wondering how this works =
with IGVM with respect to the reset.
>>>>> Recently I sent a patch there to fix cpu state not getting pushed =
into KVM
>>>>>=20
>>>>> =
https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
>>>>>=20
>>>>> Do we need to do anything else here?
>>>>=20
>>>> It sounds like in your case you needed to defer all the way till =
the end
>>>> of igvm_reset_hold() in order to load in the final VMSA state to =
the
>>>> vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
>>>>=20
>>>> I saw that IGVM was still calling the sev_apply_cpu_context() via
>>>> sev_es_set_reset_vector(),
>>>=20
>>> With or without IGVM, I see this code path being called on SEV-SNP =
reset:
>>>=20
>>> pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> =
x86_cpu_reset_hold() -> kvm_arch_reset_vcpu().
>>>=20
>>> With IGVM, this is called after igvm_reset_hold(). Given this ...
>>>=20
>>>=20
>>>> but from the looks of it that is too soon for
>>>> IGVM (in the reset case at least, not sure if it has any relevance =
at
>>>> initial boot), and it'll just get re-written later.
>>>>=20
>>>> So your patch seems sufficient for IGVM, and as far as this =
patch...
>>>>=20
>>>>>=20
>>>>>>=20
>>>>>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
>>>>>> index 411f28dde2..2ccda083eb 100644
>>>>>> --- a/accel/kvm/kvm-all.c
>>>>>> +++ b/accel/kvm/kvm-all.c
>>>>>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState =
*ms)
>>>>>>    * for confidential guest, this is the last possible place =
where we
>>>>>>    * can call synchronize_all_post_init() to sync all vcpu states =
to
>>>>>>    * kvm.
>>>>>> +     *
>>>>>> +     * That also means this is the last chance to reset vCPUs =
prior to
>>>>>> +     * relaunching the guest, so go ahead and do that here too =
since the
>>>>>> +     * normal reset that happens later will be too late for =
confidential VMs.
>>>>>>    */
>>>>>>   if (ms->cgs) {
>>>>>> +        CPUState *cpu;
>>>>>> +
>>>>>> +        CPU_FOREACH(cpu) {
>>>>>> +            cpu_reset(cpu);
>>>>>> +        }
>>>>>> +
>>>>>>       cpu_synchronize_all_post_init();
>>>>>=20
>>>>>=20
>>>>> I think when IGVM is used, we do not need to do either cpu_reset() =
or cpu_synchronize_all_post_init() here.
>>>>=20
>>>> Yes, I think they can be gated behind !IGVM, with your patch to =
igvm_reset_hold
>>>> callback being the actual fix for the IGVM case.
>>>=20
>>> Is explicitly calling cpu_reset() here still needed?
>>=20
>> The pc_machine_reset()-triggered reset happens, which leads to
>> sev_es_set_reset_vector() being called, which calls
>> sev_apply_cpu_context() to sync VMSA state back to the now-reset CPU
>> prior to launch_finish/mark_guest_state_protected().
>>=20
>> However, nothing does cpu_synchronize_all_post_init() until after
>> mark_guest_state_protected(), so the measurement change still occurs.
>>=20
>=20
> Ah I see.
>=20
>> The existing cpu_synchronize_all_post_init() is documented to be "the
>> last possible place where we can call synchronize_all_post_init()", =
so
>> if we assume that's accurate then the reset would need to happen some
>> time before that, which is why I added the explicit reset there.
>>=20
>> However, the other option is to add a later synchronization point =
that
>> happens after the pc_machine_reset()-triggered reset, like your patch
>> does for IGVM case (which makes the comment in kvm_reset_vmfd() seem =
a
>> bit misleading).
>=20
> Correct. That comment should have been updated by my other patch that =
you
> tested to something like
> =E2=80=9CThe last possible place where we can call =
synchronize_all_post_init()
> EXCEPT if booted using igvm"
>=20
>>=20
>> 'reset_hold' phase doesn't seem to be the right spot to move it to in
>> the SEV/non-IGVM case though, since there doesn't seem to be any
>> guarantee of ordering vs. the actual CPU reset...
>>=20
>=20
> Agreed.
>=20
>>>=20
>>>>=20
>>>> Though I wonder if it makes sense to implement an analogous
>>>> sev_reset_hold to cover the scenario in this patch in a similar =
manner
>>>> as you did.
>>>=20
>>> There is already sev_handle_reset() to handle the reset case. This =
callback is called on reset.exit() plaze so all state is locked in at =
this point.
>>=20
>> Yes, and that might be the better spot since we know it will happen
>> after pc_machine_reset()-triggered CPU reset, and we know that's =
where
>> mark_guest_state_protected() happens.
>>=20
>> This would even cover the IGVM case, but only for SEV...
>>=20
>>>=20
>>>>=20
>>>> I'm not sure who would still be relying on the
>>>> cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. =
TDX
>>>> maybe?
>=20
> No not TDX. I looked at this closely. That call
> cpu_synchronize_all_post_init() at the end of kvm_reset_vmfd() call is
> only for SEV-SNP. For TDX, it=E2=80=99s a NOOP because for TDX, =
kvm_init() does
> kvm_mark_guest_state_protected(). Therefore, by the time this call is
> made, the guest state is already protected. Thus
> kvm_cpu_synchronize_post_init() just bails out without doing anything.
>=20
> I guess it would just become the defacto sync point for anyone
>>>> that doesn't implement a reset_hold callback.
>=20
> I think any platform that needs it should implement a reset hold =
callback
> going forward. There should not be a call to
> cpu_synchronize_all_post_init() in platorm agnostic code.
>=20
>>>=20
>>> Since we are regenerating the state of the vm, from KVM perspective =
it=E2=80=99s a new VM. So that is why reset_vmfd() needs to call =
cpu_sync just like it does when a new VM is started.
>>=20
>> The IGVM sync, and the proposed movement of SEV/non-IGVM sync to =
'exit'
>> phase would make it a noop for those cases though. Not a big deal, =
but
>> if we had something like a generic 'exit' phase callback for all CGS
>> implementations it seems like that would cover all cases including =
for
>> IGVM, with the existing sync at the end of qemu_system_reset() =
handling
>> all the non-Coco/CGS cases (including for IGVM)...
>>=20
>> But there's no guarantee of that exit phase callback happening before
>> e.g. sev_handle_reset() where the VMSA sync happens, so maybe =
cleaning
>> up the code should be left as a separate follow-up...
>=20
> Therefore, the clean solution is to do this that will most likely =
solve
> your problem and mine
>=20
> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> index 411f28dde2..2afdb2207d 100644
> --- a/accel/kvm/kvm-all.c
> +++ b/accel/kvm/kvm-all.c
> @@ -2896,14 +2896,6 @@ static int kvm_reset_vmfd(MachineState *ms)
>      * kvm fd has changed. Commit the irq routes to KVM once more.
>      */
>     kvm_irqchip_commit_routes(s);
> -    /*
> -     * for confidential guest, this is the last possible place where =
we
> -     * can call synchronize_all_post_init() to sync all vcpu states =
to
> -     * kvm.
> -     */
> -    if (ms->cgs) {
> -        cpu_synchronize_all_post_init();
> -    }
>     trace_kvm_reset_vmfd();
>     return ret;
> }
> diff --git a/target/i386/sev.c b/target/i386/sev.c
> index aee771f692..77d63fed03 100644
> --- a/target/i386/sev.c
> +++ b/target/i386/sev.c
> @@ -2083,6 +2083,15 @@ static void sev_handle_reset(Object *obj, =
ResetType type)
>         return;
>     }
>=20
> +    /*
> +     * when this function returns, the state of the vm including
> +     * that of the vcpus are locked. Therefore, later when =
qemu_system_reset()
> +     * is called, a call to cpu_synchronize_all_post_init() is =
skipped. Hence,
> +     * this is the last opportunity to call =
cpu_synchronize_all_post_init() to
> +     * sync vcpu state back into kvm. This call here covers both igvm =
and
> +     * non-igvm vm initialization and reset cases.
> +     */
> +    cpu_synchronize_all_post_init();
>     sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
>     if (sev_es_enabled() && !sev_snp_enabled()) {
>         sev_launch_get_measure(NULL, NULL);
>=20
> I have tested the above for TDX. It does not break guest init or =
reset.
> I have also asked Gerd to test this for his test case with IGVM and =
check
> if it still fixed the issue he reported to me. I think we will.
>=20
> We should test that for TDX

Sorry, SEV-SNP

> both with IGVM and without, the above patch
> would fix everything and we can drop the patch I sent earlier. If it =
does,
> it should simplify everything.


