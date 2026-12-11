Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974557;
	b=MT/xzE08eot6EJ1GoR45TupjcbtxSzxM/B9v7QNEhdgRfDbkGkelnOElU7zNAoY7dv+g
	 96/kz3DCmn1uUmk5eh0z2TeVCP7kKFMD6PXkdrQF4dKxLoJpDKyWGdj8TEqDbXRMOrjC6
	 i6epBHD2LsMlaAqh3WXoAaYp0HUegrQZKLaMIlOPc3a7YHiHb4vv1KWSS0Gw3ETIB/nVb
	 jpwbw4ElCB+jM1MI71MKaYE1uufp0qiKlr1LFD5FP1LNIkzWaSjKuylt2YXcXyN9GPNBA
	 3k8N/flysYFteG2i651GiRorWqzn3xz8mQBrVnu3ZPS23IPCVjCafbsKyBOYP4X72fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974557;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
	b=fzArDtCNBLEtZgcEHR1MZ+rpipMvaDzmCuyYDVwB97cALa80In0gl1av+Yfbm+KODtKJ
	 /ENI5CjQmP0Q8fwJn2hV0eCBxy5BkHglgOdV3onVE1PmlzkcCeGuJ2sJH43qxyM7Igujx
	 /JxG9ktx4z9cXXDzwtcU7N0Jo68nsfEK3ZlYRDVcK0JQuTcP8eHkJ4c2h1f0eOAdmu/Zz
	 yxMVlaFp0CdNAaJw5rAW3QZ6SGXDWJ8ZqZFexAvxt2INFkMWj1ThGDKqtGusHqloRfelW
	 BVEfDy+iFsAf7tTonIL1oekjQF2MvoVghpYlxavPnuc/GwB/9eXyyt0T6zuaLwX4/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="QNCD/1lI";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LGMUCRh8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070F8606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 07:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QNCD/1lI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LGMUCRh8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796974556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
	b=QNCD/1lI1ACiVLHOuG7snjtVxn2IzPl3d5TGpesvhLpdT6IwTLPSIvw68X5at3+75VF4rt
	Zr9yZ4frGZa9rNFqn9VI6ASdKJfmrYiuFvgfu36DoHsz+9fMk+m37R10AP9KIMZm0X+cr1
	MRb7Kzccx9jQdT5+YyfPjDwZwWGAACM=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-wn9Ta3KtNimqVQDoiNN6Ew-1; Fri, 11 Dec 2026 07:35:53 +0000
X-MC-Unique: wn9Ta3KtNimqVQDoiNN6Ew-1
X-Mimecast-MFC-AGG-ID: wn9Ta3KtNimqVQDoiNN6Ew_1796974553
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so562577a91.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 23:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796974553; x=1797579353; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
        b=LGMUCRh8LrW1d2oChQEhhyRdsG5wITqMAQ0iT8QGQativAETzSA77rUMz91KwgmZbJ
         QvN5yQYiNa7arUKrSccVuH5o8Z85/B3utoNhmIY8MR4r4uVnX83ERMcvTcHiLMLN0mpA
         sGnXz7c7/w7AkG9N/qJNoNVHlroI1k6xiAwQP9RC79JXFkgQqovrccOz5dZEwnoKTMO1
         54Dt3AkMpbQ78PvDcRxrpuyHG1lSSiGxjJAy6IgzsykGYMXB1p9rrODVaOvVICftXnZ0
         oXkYGzeSI+WHuKXG6pF5/eWwFUpRakx9M6JVk1WOM+kFyfjq0qfqGsFIlMdOlKGbC9ta
         HBeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974553; x=1797579353;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grm+s25GZ8w+710LOVDs4UgNn0Omm7nfCTNxFxqcp0U=;
        b=GgUBzMy14rpOd1+Z//+Dt2D1GTwNfSqMgx0rU25NvB1iDoHGhR8EP/q442VWLqIl7I
         qWhB3/t+0AVd/YxPqiYPBnfjt62kDUI15Qvgh0wpF5ZiiGfy/mTeoKA7iv9P1WAG+dBb
         OBX56CbZ6kl49IWpu57jy/g+qxU442H32knb2gxnhxJ1kvHJSBRVnD6BbEbh3Q5EOGb/
         6lAWU61bO7VGgWTR7WP//TLv/WRBTgyxV2iLSKKcozBRh1Riab1OHOC1Vtk+Mhq9LQ+q
         TbubGeoPIusJQcp0BJY7IoXX3Km53WYmX8otcCAmCouOt6jk33+O+4Q1USzD64MxJDvd
         FH1g==
X-Forwarded-Encrypted: i=1; AL+hErF8x1gYtxd1ebziPsnTyPcnD+VCjC2GCOnC3KAvwi0uS32d9uf07VnZfgc3DH0ygy5d69U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdmTlUHnZpP6Xe74jC3pASAN9MXc/vd8YHvarmfaBQNfPu6yB/
	6hKz+oy1iHA6mLnw2Q4OBlgnHdfNKBlKCQnR9EFZZX5yn8NCJNkR3Vh62dH3dUfNEy723KEYA28
	9grZl387IWZUmFS1YvWZfgfZNHWW3oYTGGtRBpSSxnbxXZdGEk+IEoQ==
X-Gm-Gg: AZFdTZflD0Vsv+Oxfd4W1zAiidG6O8XEVC+uqgA7MQT7JY+EUL+s9/HXfFAlHTMNLV8
	OqIARzBqiZpSGUpIcTmJzHzwJyTBhM7344JIYzAgvKhKdg+i6j1Ea0TEAAsCqL/Q0qMLevI8oTl
	hylUMCdH1UYr7Z5+tvi96Efn2FCmK7DSBwEP96wHrJnmUWYa/1cR4r+CiKCXuoTXnjP264iT5N3
	qVuEYKXH4EpegfnAZT+7A986apVwmucU/vfi03YXSqhQ77E1r1L/f0njFxijEqCkdjh/Et/IPt8
	rQpsow7f1mLRRbNnojXv3B+M818+P9WUxB+D3xvEDCsbsKryb23ckhAu8bV2w3RgyzcZJjp0Zr6
	qx7XgGdChavtdnGKm2+6ucTHNxUAc1ipoy3R30UUiDRrorbh4ef/kAeCL7qVi9CjPMFf2ECFvvC
	vEreCFjx8xkDunGu09YaAe4Yt7RQ==
X-Received: by 2002:a17:90b:1d46:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b8ba81cb93mr1545401a91.37.1796974552601;
        Thu, 10 Dec 2026 23:35:52 -0800 (PST)
X-Received: by 2002:a17:90b:1d46:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b8ba81cb93mr1545372a91.37.1796974551998;
        Thu, 10 Dec 2026 23:35:51 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf487facsm2146071a91.5.2026.12.10.23.35.47
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:35:49 -0800 (PST)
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
In-Reply-To: <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
Date: Fri, 11 Dec 2026 13:05:34 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)



> On 10 Dec 2026, at 11:29=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
>> Hi Michael,
>=20
> Hi Ani,
>=20
>>=20
>>> On 9 Dec 2026, at 12:11=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>=20
>>> Currently the reset vector for APs (non-boot vCPUs) is scanned for =
(in
>>> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves =
the
>>> result in the AP's VMSA structure, along with the vCPU's reset-time
>>> register state. sev_es_set_reset_vector() will then later sync that
>>> VMSA state to the actual vCPU state prior to launching the guest. So =
the
>>> guest launches with the vCPUs in the expected reset state, and the
>>> measurement of that register state as recorded by the host will =
match
>>> the expected measurement based on the VMSA values.
>>>=20
>>> However, on confidential reset, the firmware will be reloaded and
>>> re-scanned for the reset vector via sev_es_save_reset_vector(), =
which
>>> will then be sync'd into the VMSA for the vCPU along with all the =
rest
>>> of the vCPU registers. However, the vCPU will not be in a reset =
state at
>>> this point, so stale register values from before the reset will be
>>> stored into the VMSA. Then when sev_es_set_reset_vector() is called
>>> later, these stale VMSA values will be synced back to the vCPU =
register
>>> state prior to re-launching the guest. This causes the measurement =
to
>>> potentially change after each reset, which is generally a fatal
>>> situation for the guest owner.
>>>=20
>>> Fix this by 1) no longer relying on the VMSA to store the reset =
vector
>>> and instead storing it in the sev-es-guest/sev-snp-guest object =
common
>>> state, and 2) always doing an explicit reset of the vCPU before
>>> initializing a fresh VMSA structure so that the VMSA will contain =
the
>>> reset-time vCPU state just like it did for the boot-time launch of =
the
>>> guest.
>>>=20
>>=20
>> I can see what you are trying to do. I am wondering how this works =
with IGVM with respect to the reset.
>> Recently I sent a patch there to fix cpu state not getting pushed =
into KVM
>>=20
>> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
>>=20
>> Do we need to do anything else here?
>=20
> It sounds like in your case you needed to defer all the way till the =
end
> of igvm_reset_hold() in order to load in the final VMSA state to the
> vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
>=20
> I saw that IGVM was still calling the sev_apply_cpu_context() via
> sev_es_set_reset_vector(),

With or without IGVM, I see this code path being called on SEV-SNP =
reset:

pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> =
x86_cpu_reset_hold() -> kvm_arch_reset_vcpu().=20

With IGVM, this is called after igvm_reset_hold(). Given this ...


> but from the looks of it that is too soon for
> IGVM (in the reset case at least, not sure if it has any relevance at
> initial boot), and it'll just get re-written later.
>=20
> So your patch seems sufficient for IGVM, and as far as this patch...
>=20
>>=20
>>>=20
>>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
>>> index 411f28dde2..2ccda083eb 100644
>>> --- a/accel/kvm/kvm-all.c
>>> +++ b/accel/kvm/kvm-all.c
>>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
>>>     * for confidential guest, this is the last possible place where =
we
>>>     * can call synchronize_all_post_init() to sync all vcpu states =
to
>>>     * kvm.
>>> +     *
>>> +     * That also means this is the last chance to reset vCPUs prior =
to
>>> +     * relaunching the guest, so go ahead and do that here too =
since the
>>> +     * normal reset that happens later will be too late for =
confidential VMs.
>>>     */
>>>    if (ms->cgs) {
>>> +        CPUState *cpu;
>>> +
>>> +        CPU_FOREACH(cpu) {
>>> +            cpu_reset(cpu);
>>> +        }
>>> +
>>>        cpu_synchronize_all_post_init();
>>=20
>>=20
>> I think when IGVM is used, we do not need to do either cpu_reset() or =
cpu_synchronize_all_post_init() here.
>=20
> Yes, I think they can be gated behind !IGVM, with your patch to =
igvm_reset_hold
> callback being the actual fix for the IGVM case.

Is explicitly calling cpu_reset() here still needed?=20

>=20
> Though I wonder if it makes sense to implement an analogous
> sev_reset_hold to cover the scenario in this patch in a similar manner
> as you did.

There is already sev_handle_reset() to handle the reset case. This =
callback is called on reset.exit() plaze so all state is locked in at =
this point.
=20
>=20
> I'm not sure who would still be relying on the
> cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
> maybe? I guess it would just become the defacto sync point for anyone
> that doesn't implement a reset_hold callback.

Since we are regenerating the state of the vm, from KVM perspective =
it=E2=80=99s a new VM. So that is why reset_vmfd() needs to call =
cpu_sync just like it does when a new VM is started.

>=20
> Thanks,
>=20
> Mike
>=20
>>=20
>>>    }
>>>    trace_kvm_reset_vmfd();
>>> diff --git a/target/i386/sev.c b/target/i386/sev.c
>>> index 604c2255ac..852899367c 100644
>>> --- a/target/i386/sev.c
>>> +++ b/target/i386/sev.c
>>> @@ -139,6 +139,8 @@ struct SevCommonState {
>>>    int sev_fd;
>>>    SevState state;
>>>    ResettableState reset_state;
>>> +    uint32_t reset_addr;
>>> +    bool reset_addr_valid;
>>>=20
>>>    QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
>>> };
>>> @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState =
*cpu, struct sev_es_save_area *vmsa)
>>>    vmsa->rflags =3D env->eflags;
>>> }
>>>=20
>>> -static void sev_es_set_ap_context(uint32_t reset_addr)
>>> +static void sev_es_set_ap_context(CPUState *cpu, uint32_t =
reset_addr)
>>> {
>>> -    CPUState *cpu;
>>>    struct sev_es_save_area vmsa;
>>>    SegmentCache cs;
>>>=20
>>> +    if (cpu->cpu_index =3D=3D 0) {
>>> +        /* Do not update the BSP reset state */
>>> +        return;
>>> +    }
>>> +
>>>    cs.selector =3D 0xf000;
>>>    cs.base =3D reset_addr & 0xffff0000;
>>>    cs.limit =3D 0xffff;
>>>    cs.flags =3D DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | =
DESC_R_MASK |
>>>               DESC_A_MASK;
>>>=20
>>> -    CPU_FOREACH(cpu) {
>>> -        if (cpu->cpu_index =3D=3D 0) {
>>> -            /* Do not update the BSP reset state */
>>> -            continue;
>>> -        }
>>> -        initialize_vmsa(cpu, &vmsa);
>>> -        seg_to_vmsa(&cs, &vmsa.cs);
>>> -        vmsa.rip =3D reset_addr & 0x0000ffff;
>>> -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
>>> -                            sizeof(struct sev_es_save_area),
>>> -                            0, &error_fatal);
>>> -    }
>>> +    initialize_vmsa(cpu, &vmsa);
>>> +    seg_to_vmsa(&cs, &vmsa.cs);
>>> +    vmsa.rip =3D reset_addr & 0x0000ffff;
>>> +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
>>> +                        sizeof(struct sev_es_save_area),
>>> +                        0, &error_fatal);
>>> }
>>>=20
>>> void sev_es_set_reset_vector(CPUState *cpu)
>>> {
>>>    if (sev_enabled()) {
>>> -        sev_apply_cpu_context(cpu);
>>> +        SevCommonState *sev_common =3D
>>> +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
>>> +
>>> +        /*
>>> +         * For non-IGVM APs, update the CPUState fields relating to =
initial
>>> +         * reset vector. For others (IGVM/BSP), the value will come =
directly
>>> +         * from the VMSA.
>>> +         */
>>> +        if (sev_common->reset_addr_valid && cpu->cpu_index !=3D 0) =
{
>>> +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
>>> +        } else {
>>> +            sev_apply_cpu_context(cpu);
>>> +        }
>>>    }
>>> }
>>>=20
>>> int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
>>> {
>>> +    SevCommonState *sev_common;
>>>    uint32_t addr;
>>>    int ret;
>>>=20
>>> @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>>>        return 0;
>>>    }
>>>=20
>>> +    sev_common =3D SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
>>> +    if (sev_common->reset_addr_valid) {
>>> +        return 0;
>>> +    }
>>> +
>>>    addr =3D 0;
>>>    ret =3D sev_es_find_reset_vector(flash_ptr, flash_size,
>>>                                   &addr);
>>> @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>>>        return ret;
>>>    }
>>>=20
>>> -    /*
>>> -     * The reset vector is saved into a CPU context for each AP but =
not for
>>> -     * the BSP. This is applied during guest startup or when the =
CPU is reset.
>>> -     */
>>>    if (addr) {
>>> -        sev_es_set_ap_context(addr);
>>> +        sev_common->reset_addr_valid =3D true;
>>> +        sev_common->reset_addr =3D addr;
>>>    }
>>>=20
>>>    return 0;
>>> --=20
>>> 2.43.0


