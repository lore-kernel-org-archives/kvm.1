Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815372;
	b=ObbvC4aux/B03LZsqfbV5eVBOqwtquKlRLW4a6ACN0kBgifNtm1tDNpF6krMs5MILZbT
	 l10EXr/XGjjuAB7EhhlLCX7zXGwSWIxn4rdN8c/OHhRAUZzRFJXS23LCoFLwT5ScDT5Jf
	 ZnS/c1UVi9L3iUS6VVK+tGML9foUoSpWbeMNnwF5e2h8z2r7CjNvoN8q0KCYQSdFhwZHz
	 l1z1D6MK+KCt6k9ye3PC4lUAlnNA6xXS88m0VhIFPHRQG1+iXKtYZy/9JyqHdbnPBKq+m
	 3Ma/XgpUv2hMOsYJ007ygpkOX3fy8z6j3rbtxaw8sq1YwakaoTKFL21XwM56/HlWw+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815372;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
	b=Fp0HpU2j40WSVhzvcC3ENDVOD1Z3dyQkU0g7sO0zVA8JWO14mLKpB3n+b+MFnTqULv6Q
	 sTQccTXmRhjT4RHXEcREkKjb1qFHEpPeq37bRh6zz1B3xTmf3rJWAFcLA4cd293F4B6l1
	 aFEA4VapeD7MH9PajzW9wzJB3dd450F97CCZDr5a6VYwAOyupJc9Ev/a1eoc1oXFH0s8Y
	 Q5XmshC0Uh+mx3JXyVtG1IeT88zArrg2SBejijD3cS4lIBFSgOXHC/HObCueYNtxcGSLO
	 iEb7QiR0zYjghxQLKKzIYbSywYchtpCpY8gXxnSqB3ePpyM2HQhzgYKM+K2qGVL0rBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gzWrTHRC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="F/pj1KC4";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E320A606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 11:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E320A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gzWrTHRC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F/pj1KC4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
	b=gzWrTHRCcfzfgp4OqJQEXfAlqutDV2WxLFp+em/R47xdsO0WONRQE2P4Ddes7qfCUap24L
	KjzjKozY68ofpfqDuGf04BTF8WP9lk0b3vnoGZEJQAjhu3tDRnfZYyas/nVvpsWVmKWxhc
	PnNeZ7jXxO4ol+YCEIpnyZMNC9FX9G8=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-r39TtaGuN02JwVPzpqGTMQ-1; Wed, 9 Dec 2026 11:22:48 +0000
X-MC-Unique: r39TtaGuN02JwVPzpqGTMQ-1
X-Mimecast-MFC-AGG-ID: r39TtaGuN02JwVPzpqGTMQ_1796815368
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso398851a12.0
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 03:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796815368; x=1797420168; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
        b=F/pj1KC4iFfySMP8sVS5bzIQA2UTVsq33GUOE2u//d2lyn4pWFCfMid0at8++331xB
         GVBrV4KHnQMfl3yuWyGXhh2gYi+gl7YCUmYj067F59RYS/b547ViqR230cGp+8THCogN
         +hoi2QxQW832guWyfXfjWdotf3dgsKCKokkE43bqcCUhoDkWbIan6hYvROZVLxUygSRW
         mpq4/uS8uq74iqdFSPVESLvV2k6yTd0vNHoiGjVsscwxkY0D7KIvAbYe4ibYP9/8YT9n
         9/UaAtqWHx5aAw7tPuIOT/nyCIMGATx6wxrw/GP9RPqGs1ARxVfairZI1+sIRtA/MrI6
         LYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815368; x=1797420168;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LJ+RXbQehZJOW4LLDLJZC2DqWQJj++6G60jbscKNRk4=;
        b=FOSG8dixefrB1SN/RBg9e21crXt90HCKKpqezp6/Th+CggwQD2mLrci6CstatnA6al
         o+TWXRfqMFcfVhXfRBD2cD30A8q5jaP6Axgcf9OxuphzksCv5O03b9HU+xkNuYYjXXg0
         Te9KoLFuiIGZTtvNDTKpN8sC6ZFURRPDOXU3EjNvPAC0YOJ7fVwfE6YQ//oSZA/YPVjR
         ihtztukLOlQUHYfFhNH17OyVo2lewhCInJTnTZor9/KNKqUzgkVuz0PV/92eW4OWyplS
         qXW2/E56Zd36jZjZ9LIY4fy8KtrsUBEX7OOz9FAerYX6QsjBDm4EATKzbywmqs/f6sfa
         KaOA==
X-Forwarded-Encrypted: i=1; AL+hErEKAEPyJiZHkwM0QkTPltoN2scsX6ebZAY4sfVdjp3f11CqJrvNVlT+BicUF2nGNkXKfec=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZnxMTX53FLGqkqHsXuSdMW2z2zwZe6tYYS2zWguAFBe10wmpi
	QzlNDpS07MJaHqlmV5R7S7LR5wLUoWN8+47f+kCie6khBeK4aHtb8i278wcEDALHXSp8BbM4C/n
	cuQMlVy65NctJpv1BTKoHJu6QccLynvmcYvpGxYMIi4lGh8c4idKY6A==
X-Gm-Gg: AZFdTZcSSih2WquywVJj+0QjTduCw8VFmdbz5qKbrVmUCzvKQyLGGnC2D7LkRGVXyWU
	aQhmjhLZL8+BetvHR0UfjqQDyHNF8GpfLZJ6vVhOIv/twKkvGBESK4bYVhGUIhh6GKQUQbbdE6I
	MMapkICpbatr3mFx7WMnGeiq0zm+7WtLLmaaLJnGDaNwUmGpBb5HoHtcNSL+yShhWVDrI/04lUZ
	265ZjlNFGSAvp7q/e6yvb8Ksf9RNwkRcdP86Btow/vwVO0uoNgpJCYJndbvYXTkVjvXr0W7Pw+q
	heQWxnVN3y2yGpXzHQwB/CFOXy4dscA/SzfXDjRkO0x7cCyUa/CmDYMCzU9RFsl8Rh1kuMh8wa4
	D8B9Olm9gf3munbJi4GbWnQ1P2JsTuyrCFpgtFkLlp2y6Jspd0udccnhGx7fCSsWhY28YNBjM++
	EkYiDtV0bRgzMAAcAHzv5LUqt+
X-Received: by 2002:a05:6a20:d505:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-41c5cfa5f49mr3075030637.46.1796815367603;
        Wed, 09 Dec 2026 03:22:47 -0800 (PST)
X-Received: by 2002:a05:6a20:d505:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-41c5cfa5f49mr3074999637.46.1796815367081;
        Wed, 09 Dec 2026 03:22:47 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm641176a12.18.2026.12.09.03.22.44
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:22:46 -0800 (PST)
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
In-Reply-To: <20261208184129.24960-2-michael.roth@amd.com>
Date: Wed, 9 Dec 2026 16:52:32 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)

Hi Michael,

> On 9 Dec 2026, at 12:11=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves =
the
> result in the AP's VMSA structure, along with the vCPU's reset-time
> register state. sev_es_set_reset_vector() will then later sync that
> VMSA state to the actual vCPU state prior to launching the guest. So =
the
> guest launches with the vCPUs in the expected reset state, and the
> measurement of that register state as recorded by the host will match
> the expected measurement based on the VMSA values.
>=20
> However, on confidential reset, the firmware will be reloaded and
> re-scanned for the reset vector via sev_es_save_reset_vector(), which
> will then be sync'd into the VMSA for the vCPU along with all the rest
> of the vCPU registers. However, the vCPU will not be in a reset state =
at
> this point, so stale register values from before the reset will be
> stored into the VMSA. Then when sev_es_set_reset_vector() is called
> later, these stale VMSA values will be synced back to the vCPU =
register
> state prior to re-launching the guest. This causes the measurement to
> potentially change after each reset, which is generally a fatal
> situation for the guest owner.
>=20
> Fix this by 1) no longer relying on the VMSA to store the reset vector
> and instead storing it in the sev-es-guest/sev-snp-guest object common
> state, and 2) always doing an explicit reset of the vCPU before
> initializing a fresh VMSA structure so that the VMSA will contain the
> reset-time vCPU state just like it did for the boot-time launch of the
> guest.
>=20

I can see what you are trying to do. I am wondering how this works with =
IGVM with respect to the reset.
Recently I sent a patch there to fix cpu state not getting pushed into =
KVM

https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html

Do we need to do anything else here?

> Fixes: 98884e0cc109 ("accel/kvm: add changes required to support KVM =
VM file descriptor change")
> Cc: qemu-stable@nongnu.org
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Marcelo Tosatti <mtosatti@redhat.com>
> Cc: Zhao Liu <zhao1.liu@intel.com>
> Cc: Ani Sinha <anisinha@redhat.com>
> Cc: kvm@vger.kernel.org
> Signed-off-by: Michael Roth <michael.roth@amd.com>
> ---
> v2:
>  - Fix uninitialized use of 'sev_common' variable
>=20
> accel/kvm/kvm-all.c | 10 +++++++++
> target/i386/sev.c   | 55 ++++++++++++++++++++++++++++-----------------
> 2 files changed, 45 insertions(+), 20 deletions(-)
>=20
> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> index 411f28dde2..2ccda083eb 100644
> --- a/accel/kvm/kvm-all.c
> +++ b/accel/kvm/kvm-all.c
> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
>      * for confidential guest, this is the last possible place where =
we
>      * can call synchronize_all_post_init() to sync all vcpu states to
>      * kvm.
> +     *
> +     * That also means this is the last chance to reset vCPUs prior =
to
> +     * relaunching the guest, so go ahead and do that here too since =
the
> +     * normal reset that happens later will be too late for =
confidential VMs.
>      */
>     if (ms->cgs) {
> +        CPUState *cpu;
> +
> +        CPU_FOREACH(cpu) {
> +            cpu_reset(cpu);
> +        }
> +
>         cpu_synchronize_all_post_init();


I think when IGVM is used, we do not need to do either cpu_reset() or =
cpu_synchronize_all_post_init() here.

>     }
>     trace_kvm_reset_vmfd();
> diff --git a/target/i386/sev.c b/target/i386/sev.c
> index 604c2255ac..852899367c 100644
> --- a/target/i386/sev.c
> +++ b/target/i386/sev.c
> @@ -139,6 +139,8 @@ struct SevCommonState {
>     int sev_fd;
>     SevState state;
>     ResettableState reset_state;
> +    uint32_t reset_addr;
> +    bool reset_addr_valid;
>=20
>     QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
> };
> @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState =
*cpu, struct sev_es_save_area *vmsa)
>     vmsa->rflags =3D env->eflags;
> }
>=20
> -static void sev_es_set_ap_context(uint32_t reset_addr)
> +static void sev_es_set_ap_context(CPUState *cpu, uint32_t reset_addr)
> {
> -    CPUState *cpu;
>     struct sev_es_save_area vmsa;
>     SegmentCache cs;
>=20
> +    if (cpu->cpu_index =3D=3D 0) {
> +        /* Do not update the BSP reset state */
> +        return;
> +    }
> +
>     cs.selector =3D 0xf000;
>     cs.base =3D reset_addr & 0xffff0000;
>     cs.limit =3D 0xffff;
>     cs.flags =3D DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | =
DESC_R_MASK |
>                DESC_A_MASK;
>=20
> -    CPU_FOREACH(cpu) {
> -        if (cpu->cpu_index =3D=3D 0) {
> -            /* Do not update the BSP reset state */
> -            continue;
> -        }
> -        initialize_vmsa(cpu, &vmsa);
> -        seg_to_vmsa(&cs, &vmsa.cs);
> -        vmsa.rip =3D reset_addr & 0x0000ffff;
> -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
> -                            sizeof(struct sev_es_save_area),
> -                            0, &error_fatal);
> -    }
> +    initialize_vmsa(cpu, &vmsa);
> +    seg_to_vmsa(&cs, &vmsa.cs);
> +    vmsa.rip =3D reset_addr & 0x0000ffff;
> +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
> +                        sizeof(struct sev_es_save_area),
> +                        0, &error_fatal);
> }
>=20
> void sev_es_set_reset_vector(CPUState *cpu)
> {
>     if (sev_enabled()) {
> -        sev_apply_cpu_context(cpu);
> +        SevCommonState *sev_common =3D
> +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> +
> +        /*
> +         * For non-IGVM APs, update the CPUState fields relating to =
initial
> +         * reset vector. For others (IGVM/BSP), the value will come =
directly
> +         * from the VMSA.
> +         */
> +        if (sev_common->reset_addr_valid && cpu->cpu_index !=3D 0) {
> +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
> +        } else {
> +            sev_apply_cpu_context(cpu);
> +        }
>     }
> }
>=20
> int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> {
> +    SevCommonState *sev_common;
>     uint32_t addr;
>     int ret;
>=20
> @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>         return 0;
>     }
>=20
> +    sev_common =3D SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> +    if (sev_common->reset_addr_valid) {
> +        return 0;
> +    }
> +
>     addr =3D 0;
>     ret =3D sev_es_find_reset_vector(flash_ptr, flash_size,
>                                    &addr);
> @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, =
uint64_t flash_size)
>         return ret;
>     }
>=20
> -    /*
> -     * The reset vector is saved into a CPU context for each AP but =
not for
> -     * the BSP. This is applied during guest startup or when the CPU =
is reset.
> -     */
>     if (addr) {
> -        sev_es_set_ap_context(addr);
> +        sev_common->reset_addr_valid =3D true;
> +        sev_common->reset_addr =3D addr;
>     }
>=20
>     return 0;
> --=20
> 2.43.0
>=20
>=20

