Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507101;
	b=wF87WDrREpg96aHKWr8ggWp0Pi8bixYWt9coHUFKEOdPCCd0eTSQKjJlgvsQxwXUpo7v
	 KnUUu2UXR3K3wqdG3770PMQr8mUJxM26GkL/SQjCI6gleWs0YK1ulTNmj9N/OF3tSk6PV
	 806Pe1vDagg4xOrC2GiyQwk8uST9rkbXQiDvpqyEWvUNS7JXv/dnECXKooMPYNq2bufwr
	 1jEyGtL94SH/LlnnLtWcGrZC1VnpDEPCcTlFzJUIxBVffL7aBwC+eWEBomjYdCRRn3o0d
	 yjSG//KVoi8dczvyBSyb0FUzYSkInz9Sp6SQ0AJV+FmZgUJjn48zoewLUhia+MBkUgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
	b=frq6DPx9B4n4NnG/JdQq7Kisb5AF1zfHH6/xFPPVchwyj95vxvUu+U4BWH49ehmjOdrI
	 YdWp/som40fR4TEeJ/qFq17sK/4aC7ABUzcCsRSp17ei3h9BshFPEOHLTnQO4R+m8pVOZ
	 uQSsq7Ydiy2zFyHIN7LluGi/dKo79rMAfkCCE9NxVUh1bf7epB2BzuYkjZ2HZaFHAq0NQ
	 OjBOribvI1jo0IX4QwOZaPANqhl2Vemy5D/M0rlfntNUAwOQFTjBtAjfM4tNqrH/Ied5l
	 TrMKCBCasH6g4EizFtBpy3GofRv12IlYXHIjsU1zYa544DuHgFZLtmB2ue233tZXrBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHCSFj7p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB39606A329
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB39606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eHCSFj7p
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso6090845e9.0
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 03:31:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507100; cv=none;
        d=google.com; s=arc-20260327;
        b=YDNJ8HdpKVNQ+tDXVJfG/Km/BM4SUilTBD6XHgFI5+UZVDr7xH78Y8U3GTi/3xPLXG
         0BUvbDzEqTLCwEdzDteRjR6/aRekz3Iq2xJwG6XivA67kbJTwKI3+s24KWuDuFyWhPC0
         5JSJ4rohcGuF12TElER13inyRJti0iPcyTago7wqDVKWaOfOfTXgjc68hYQegeyLOXAU
         0mG+qP7atYKQhG1MumDx1vLGBMkd7PAs5i6HWjkAHno2p9roYaysebteHVDVt61WpmDP
         lt4dP52p7JGLrHzuVmcZjRrb7qI0VY8GYdgS0KilJe0X9U/Il9q1ZSpLg9ZlmOIw2K61
         +fPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        fh=eevMJmbMD26AV5hLb2kobzMqcC+/xtv2ISsn2n7LLS8=;
        b=otfmpmcgoDEJpgXOmXFa2fNXQA9Y2gtnDghbrc4ctre/iDusKt151If78UOQ+d6Yd+
         n/Y1TxuIo0bwuFPyI2KIO9uWgEM0nRCEmimm9Bta/4qjcFr+HZGhLmr14QG9NYMgfFMr
         lAYd/mtcOJ3ZgO0Tsqs+ALYgJNlI+zaxoUXx/wr3yvIKHQ7ily1tgh0utP38im31Ejl6
         MgeQHQsEYsT4twQMuxexT04kYmr8Ye2GA0eMHA+wjzO3U7dshyAtmE+7rauoIG0gwLZl
         NAFupaWFqZwGMJZEKTH8jJEOTm3JsrAW1NEupaxeOug3zCTNQMdtV42vsFDkUQ6ZS8t0
         /Hcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507100; x=1798111900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=eHCSFj7p6VGPQSdft6AAAVF2kLUiuY+7VX2zCTXVv+tptNUV3zlhRbM53OGbRMF+rp
         Jmljg4gSp7IXfRBRDxCkQHlqLY+lrLpQZhBAh9MQtFHkSISlgWEoHpAra54i/qKaYFqk
         Gl9RmRdnB25RyU23Wrp2SSRpoN5oAPmDApLiJVmISY2spwWkFSDXu7LKtXpfhb7Y0rG0
         PdnRnnjDFQf95MJTGtgxAqoNtUphcXIhXJHZhLQ81TiTauCmJqUKri1gE0+oB7QC6STM
         xf5bOpRTsDyiqSbdKBPA3/ycKJK7ZsfvWNqjSHBkOUI4q50xndePWmZFgnuJNCNdH1Gq
         A/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507100; x=1798111900;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Axu+8+EkHe+lPV+pIfGL+2dRJP33j90ZzMyycMmuZz8=;
        b=HaRiT7Y+jFVDQ++6mUj+uTCWhyN+7/zbo2N03ItpC4B4sCfeFDR/Y8FGZoUTCcja0l
         D3EzGbgIZlYucg7zMwvqwqIoaOPp+UAW0RseDUfGLlheD9W8vgKN14ogUkip9qx8uSBh
         1qFhdkdK/qaQi+aMTcYl/rCUy+Qq3C53m9mcNlwR8D2mHApthXrYyOmYpyX8CCggd1+P
         DG0/jNubQ+dbooodk6/jyB7pHAmdfik9fxy30hguHLKNYXHzC4zwQve/UBl21rkApjgA
         AIfAu1CZ2RNnAT+cyuz38d16fyJ8wVF+O1osa7c7k1Wcmrw0Gog+1bVKlGvY26yxMwsG
         A7Qg==
X-Forwarded-Encrypted: i=1; AL+hErH+7uOBScIm65RSL7758t3FX+EBRt3/PnMs3LE/l6j6lT7Kw6oZ9OjhC4DEzqh575tecfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU9vMy9Te4NCCRZl8P+jeMsCcvhZolb/aOiOLtatx6V7QPxtIi
	9bLLbwU6ObkJ4mbxmVNeo04+8ULio8XXDGKAROryKwJaYJj/5ifFisKULlEICCSt4rN24eK2c9f
	KYVqCp1hZZaTWcSv/Pm15vpR7Vw4RtUc=
X-Gm-Gg: AZFdTZdiMVH41SmFN8TN8U3WoQUwHGFhoJU6Gl+DtCSGKgXcT1WdNm67UsZvM5+XY/d
	1yBwH+p9meol6BOuGm97DiJeDyli+KqWkBNsiDi0Lts1FjE08gA1xvHrH+7XzwjckBxSG6IYkY5
	+sMT8PdEMssjkxO9A2oxX3qf2YPxpjnjKJXplsDDfK2h2H57YUs1423AOOmzFns1duIobmf6j1y
	HhjSWRoHTJXbZ6dh1B/Yb81yK91D98ItRJRKPbX4P1iNQYa0NJBPwuvhJzWGfKn2Qwo7EB+SsI2
	H6FOYN7DSokL03VvQ/gKvVdlfQIXrt4rVP+r1myUcCFRUO9j1QoQXhRic6u24nVR11N82MOr0n+
	ncnUlYlCp6jIDP/iRwqKqsKyKXBNFuzlPU3LB5P/tItBinXCXkhuO12fFIQRaJKKi2iIHqKqfda
	X/fPGz85vORVmwg6l5f64UhGOAeIlXE4MVZ5Mw
X-Received: by 2002:a05:600c:37c4:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bd9e11a7c1mr25048245e9.11.1797507099274; Thu, 17 Dec 2026
 03:31:39 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201205558.1318-1-shyckless@gmail.com> <20261204101403.6ab8973b@shazbot.org>
In-Reply-To: <20261204101403.6ab8973b@shazbot.org>
From: Wong Steve <shyckless@gmail.com>
Date: Thu, 17 Dec 2026 19:31:26 +0800
X-Gm-Features: Aa3M54o10knwFcut2c31YTS2EeLPJmrUlwWGcPenJXoGL9DFv2k2Z81zvd2eHao
Message-ID: <CA+X8SdjU4o6jTjO67t=4yLLs7YMCyh5vtkW0UtYtJ2GJ_mMFNQ@mail.gmail.com>
Subject: Re: [PATCH v2] vfio/spapr: Check the whole IOVA range in VFIO_IOMMU_MAP_DMA
To: maddy@linux.ibm.com, tpearson@raptorengineering.com
Cc: linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Alex Williamson <alex@shazbot.org>, mpe@ellerman.id.au, 
	chleroy@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Madhavan, Timothy,

  Gentle ping on this one. Alex is fine with it. Madhavan, could you
  take a look at the change to iommu_tce_put_param_check() in
  arch/powerpc/include/asm/iommu.h, which now takes the number of
  pages? Timothy, could you review the vfio_iommu_spapr_tce.c part?

  Thanks,
  Suyuan

Alex Williamson <alex@shazbot.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=885=E6=97=
=A5=E5=91=A8=E5=85=AD 01:14=E5=86=99=E9=81=93=EF=BC=9A
>
>
> LGTM.
>
> PowerPC folks, please ack the macro change.
>
> Timothy, please review.  Thanks,
>
> Alex
>
> On Wed,  2 Dec 2026 04:55:58 +0800
> Suyuan Wang <shyckless@gmail.com> wrote:
>
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > VFIO_IOMMU_MAP_DMA checks the request with iommu_tce_put_param_check(),
> > which only checks one page against the DMA window:
> >
> >     #define iommu_tce_put_param_check(tbl, ioba, gpa)          \
> >             (iommu_tce_check_ioba((tbl)->it_page_shift,        \
> >                             (tbl)->it_offset, (tbl)->it_size,  \
> >                             (ioba), 1) ||                      \
> >
> > tce_iommu_ioctl() then maps the whole size:
> >
> >     ret =3D iommu_tce_put_param_check(tbl, param.iova, param.vaddr);
> >     ...
> >     ret =3D tce_iommu_build(container, tbl,
> >                     param.iova >> tbl->it_page_shift,
> >                     param.vaddr,
> >                     param.size >> tbl->it_page_shift,
> >                     direction);
> >
> > tce_iommu_build() and tce_iommu_build_v2() write one TCE per page,
> > entry + i for i up to the page count, and nothing below them checks the
> > index. On PowerNV, iommu_tce_xchg_no_kill() goes through pnv_tce_xchg()
> > to pnv_tce(), which for a single level table ends with
> >
> >     return tmp + idx;
> >
> > where tmp is it_base. So a mapping that starts inside the window and
> > runs past its end writes TCEs past the end of the table. Each of them
> > holds the host physical address of one of the caller's pages plus
> > permission bits. v2 also stores the caller's userspace addresses past
> > the end of it_userspace, through the same pnv_tce() lookup.
> >
> > To get there the caller needs an enabled SPAPR TCE container with a
> > group attached and valid memory behind the whole range (preregistered
> > for v2), which is what QEMU sets up for device passthrough.
> >
> > VFIO_IOMMU_UNMAP_DMA already checks the whole range, as
> > iommu_tce_clear_param_check() takes a page count. Give
> > iommu_tce_put_param_check() an npages argument too, and pass the number
> > of pages being mapped. tce_iommu_ioctl() is its only caller.
> >
> > This relies on commit 0b271f7d7f5e ("powerpc/iommu: Fix the overflow
> > validation in iommu_tce_check_ioba"), before which
> > iommu_tce_check_ioba() ignored npages, so stable trees need that commit
> > too.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 5ffd229c0273 ("powerpc/vfio: Implement IOMMU driver for VFIO")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested only (powerpc64le, powernv_defconfig, W=3D1), I don't
> > have a PowerNV machine to try passthrough.
> >
> > Changes in v2:
> > - Extend iommu_tce_put_param_check() with an npages argument instead
> >   of adding a second iommu_tce_check_ioba() call (Alex).
> > - Cc powerpc folks, the macro is in arch/powerpc/include/asm/iommu.h.
> >
> > v1: https://lore.kernel.org/all/20261113-vfio-spapr-v1-1-e3107da71f5c@g=
mail.com/
> > ---
> >  arch/powerpc/include/asm/iommu.h    | 4 ++--
> >  drivers/vfio/vfio_iommu_spapr_tce.c | 3 ++-
> >  2 files changed, 4 insertions(+), 3 deletions(-)
> >
> > diff --git a/arch/powerpc/include/asm/iommu.h b/arch/powerpc/include/as=
m/iommu.h
> > index eafdd63cd6c4..33583dfca9e8 100644
> > --- a/arch/powerpc/include/asm/iommu.h
> > +++ b/arch/powerpc/include/asm/iommu.h
> > @@ -306,10 +306,10 @@ extern int iommu_tce_check_gpa(unsigned long page=
_shift,
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> >                               (ioba), (npages)) || (tce_value))
> > -#define iommu_tce_put_param_check(tbl, ioba, gpa)                 \
> > +#define iommu_tce_put_param_check(tbl, ioba, gpa, npages)         \
> >               (iommu_tce_check_ioba((tbl)->it_page_shift,       \
> >                               (tbl)->it_offset, (tbl)->it_size, \
> > -                             (ioba), 1) ||                     \
> > +                             (ioba), (npages)) ||              \
> >               iommu_tce_check_gpa((tbl)->it_page_shift, (gpa)))
> >
> >  extern void iommu_flush_tce(struct iommu_table *tbl);
> > diff --git a/drivers/vfio/vfio_iommu_spapr_tce.c b/drivers/vfio/vfio_io=
mmu_spapr_tce.c
> > index 1c0eec228cc6..f92db3c2f02d 100644
> > --- a/drivers/vfio/vfio_iommu_spapr_tce.c
> > +++ b/drivers/vfio/vfio_iommu_spapr_tce.c
> > @@ -948,7 +948,8 @@ static long tce_iommu_ioctl(void *iommu_data,
> >                               return -EINVAL;
> >               }
> >
> > -             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr);
> > +             ret =3D iommu_tce_put_param_check(tbl, param.iova, param.=
vaddr,
> > +                             param.size >> tbl->it_page_shift);
> >               if (ret)
> >                       return ret;
> >
>
