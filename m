Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=sE3vdG8nGq4mAJJmAl5wqppTVEI7ZeOwydsKQ3av/BqBwvT14/UscqkbH2zfPSRZb6h8
	 pgGW+wq3YbB5ffVx/EC2z9HUkgtIabpscdg0grVegORb7wSQWc4ZCgCyXE+Lg4ymc2o6x
	 TqqHaKE8ykYPg5OdYv/k8zfjAFtP7Lz75fASbwbq5LAMd2HY/VkEs5fopyJ8aaQ1dtxuu
	 r9NOLlLvjNODwfjj3ZfZv0Tyg6lf3sn2IL3g7IyoZH3ykVsWLztTVra48z/V9nmg66hlg
	 /iyXz5b29PdIAwwYzb8irZg31O3yFsvQgIYTMiK8Lfxg/aCPxHnhzVaVMJBgUN6JvIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=d+yxodWEWnGBNvZnvp8wGWnLwkCIWildgEepEGHkFYoKCd7+7+buIaDW5vNePxEs87yI
	 +hp1viZm4Ixe7NV5++SOJauNq/CBAMKhLJsTYVxZLFEnOr38q+BBLLdEqs4Owsj/ZSfLp
	 3L+dwuCHqmndV1nJnpXt9oEeqsb1d0fKq/87YpSDo+ME0RthKN+ZekkyY/1VSA1roRpcW
	 aCXj3T7vnHBgd9sA6yGv+Jl4ZzkWFJU38o3EBQ8rSEr19HJGGu9pcvWUGfwZwvrBZ00xy
	 85ZqzR3MGZJsHW9+MQaxzhbAPdEboGFG4yomCI3MIa/IawO0JekIC+Ah7Jl328t/ooA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D45606A32F
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D45606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so136021365e9.2
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=lb7kNx4aXjwtwhIl6j5F4Urziz0ZbMitcvLUFvAWy15NL9krB8Rv4oSpb9YUBXFYTn
         9k4lBivIkOOISdgAGBPOYLtkwiHJZMjB0Lk/WWcODe5taNlqEgK3tySZu2q++thdApuJ
         O572cOs3WMUTN5LaJy8NlxpaAjDGW3gGq5Hkjs1UZIHHExmFmo1uny8xYY/YGgIyABF2
         m17C/Vl64DeaL8apwtwskcF8ifzuHwCpdCMcXxQacAiqe4gZfyCAIyxuUjnzxz6zX7Qm
         VYcrcxfiTMtEK4OKn8/2K/nGOPOvxOXZcsPnicBox5GZdN9ObSkreMBSYfBwK4JfoWHs
         dKQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=VaT7TB+4cCnvrrHmPSX1dimS/KwVssWCM7SCrAf0Tk4=;
        b=GReHBQ7VhVfc+1GJICIXoDCdbxFgCPdHGvbRKgNaaeuKIzOCSKgULfuN5TjOzNEM4W
         3lOCSyAktjj7w4Cm8DrsPef0j+ikh5qnsACYuDu4dxqR0LMY4dYU8qoiEzRoaKeA+nrw
         fQV/sCJMd/L7Bpvy0oh0fcv4F9kAn5ARK1vAqkVkDnhdy2s1d6SDMbQHrEWRUG7jNRo5
         /iDMrhVbybct2CSVgVGLSwJJ7IaQuJ/LdLnW/3k6oYbRKPfYFcWz3vr/bJRgXX6+NFDY
         +oxWqpCL+uO7IFNeIJDNWBCnKdgdXI6ogm3h2+Mhq6LvX5dxHSnJki2esAP7o19twlse
         jIbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=ZlDTa7KIu+eeSRtbSPGbuH4qvwnyOCtF9ZOR3/+b7BlsU293nWqC8c1K8RVZ/IxYzJ
         0aD1Gy+yk9fsNplmALPhD5HlHMk28TEp2oABD38C6NnTGYr9vVN4UzUoVmIyaHHznPzM
         pG7fS6XOIYAJm6xZTOzCENBXvWTCw1pPPFCw63YBBnzv0b02+tbDCbNjNN0oTjpi7F+j
         t1SUxw/mEB68M7Ds9f3Zgim+puauPCD0T/IjrD0PfDG3UMVuLK7ON49zLL8H2axlHcCl
         8/7T0rLhlVdYgZBpgrmsap+myzdiP+sPmS9CU0w1WWDK72ipwmI8m7vGdp+CfURqHHHQ
         OESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=21gL+weUopI/od/gV//uh7TTMElDqiiygbt/G5870YauWD55jwR26FoQWqs96AmWpb
         8E81BJuK4RzYB5agccFpSU89X6lRbVDw3PtsWHK5LDsXRBG96J3CNwZ6YmxllLUOCEEQ
         /C5/E76dphI9ClNUPVRC7bvD4AJA7m3Hp4EWukZRiAhvJMgBU0chyxPKAvDqaGj+ZzPk
         A+Dv87faMPfukAc2j4sRqxWlkPWAJ0f1Xe1vgAQ53oh+Hx4yRghm3ySiVUzDXlM56yfy
         dZhmRA/+kZtuTftj9i3purb9E223MgmqihB8DC2/Xi0BX1N/EB71A54EGHbfljuiI24X
         /syQ==
X-Forwarded-Encrypted: i=1; AL+hErG5aUVVj8R2FRZZpgsREANHly0a6GtJ7FXmRPk53UdGPj9e+b2qZ/FiZcCVzIJWDCasqt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PkzaqjoG3wuShlk0lylUcMtxc0nEyNSwWBSnwWVaezsIO4Vmo
	tfNOMSxGT0jn/faD24BbfyN6lQTU9ViCnc+nJBiZGStLP6xy4vjFAUU45eEI7JI2fp7AZFliuqW
	0YA6rb9vSsWEb/kLIQIyGE5ASGAhhYlIaG30Gestmjg==
X-Gm-Gg: AZFdTZeGPriGO1dl+/1gy+RNi70DLTpziX58hS6OmjX/pVQHPwQDH1CWOAvZJZVHtVV
	sNWR+LsYYMt22O1qySnfQORXFZOdPvzEwpfMg23kf2p6MY48kWnAlkukxq5hqPq1OG43wXXMDy9
	784B4tFdvMUkORV+cl/ua6QmlW1pYSidqlkoM2oHsoaC40D8ED6jgmho7gSZOz64+qGTejG3GfL
	9LuS5765+7YHGAakq8SGUk+E4B0auCUPpdZLBZGC+jQ+p1x6jZmizQ6hOW2b1zpDCMLiP7HA+RE
	H9/ll7wMvETumluIaKtPKtT9HPEQn8WjNdLaMicOFeKNYYD0GrAwHIP3PAx06tILt7KkscK7z8D
	RUemDcA8bJ/5xzBk0VBrtoqlE2wlROJ3UtiBeFo6nGP7o0lE7Plm81HaaEmQQolfATahUEHpogK
	WDA0jpflpHXxGr8DeRDjW7bt7yTJesZoUfsUDIUdsiGqrDDIozgMYu1w==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
