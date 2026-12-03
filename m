Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315266;
	b=tzhr7XIh6F7WkwGzJw4bWhV67STkD1PTbosI+hXZ/zzcMo6LM2Nph1xBr8D+QAyW7AKU
	 7s7+4zHyyms56EiTfKChMrLKUXdcFg0D/WHxfHZO2TBgUB33xhr8dy2zYE2JMmXIzAjvF
	 MgCUpIsgyaKX+qegz8Gih/Xspyv+32GkHexggsXGWqF6VOBoj8i8QCROnTg4rd8m0nMdf
	 fRTsozZi+8yNJewo+JNXxnDlCQmRyqQyHy1jhbPHqtVF5H4/BD5ZODmL6B/KqF4vmxB/Q
	 tGrRio315oEXPPmRNSprUVsSoEkwGhB2pSO32KNMdtIFzbrj0um0uHkDl7pova9ciWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=wuwVpq8oLD5t9DDcUa3CKR17KNxSF2lTYO1kw/V4VCXkq5OtX8CYpuE2oTgmIQJEIhS/
	 mHQFNwXgQ2CrqU4vIVHlEFjnRHs7HE0LQ3CUra+nIYZ0P//IwHpfbwUO92N4Pps4otkIQ
	 4r+oo/Pa4g8/eyk9iDooZ+mCMvbtRFAGfgnaKMD2qWScxl2giK13I7JrOl6VMBFqHRWji
	 aH0IBgbhCCa7X0KDaompxQOq6P+i0M7buP0BuKgXIXI4uP3M7kWbLuVc4VMBv2mgWwYdn
	 CtmeRfM4hoKXupDLDVF0Vc66gG+M/0Z6puq8H0Bka0Ex/1nmuzLfJgHpd7A56FtB/Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F009606A332
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F009606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525912ac21so10368866b.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=BO5dUTOb76EfOV7NrHnXBnmeYaklic/OVbOax0lroQIKve9+yeizN+ddy3KW+aJSTA
         ZJzqS7luOaak4rUgfgWAQi/JWb3IDepi6uBTKJXxOw+rguaHQix539SEqjKBIXJg5Ccq
         vlr0t3gt7vKunsbx1o5Ff080tU8EsTRsbaKGMt7kAW2HtIsJsY3LxNNXGiBwKrwev3AA
         SUkEr7qd7GK5X1gRaog17fYSWtxc1y5lvd937doy++wd77sRBsNKApE2tNPr/QLjrh4c
         B8l6ryftfX2oWmK6/XFBc673VBVHUlSfqqE/pJKje9onJ9HfI6shY06Kb2FrIZzA+qlB
         ABUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=IHT2S+ZzVSGXTPmwm2i2ensJoxGLN54fhBfF3Zit9ok=;
        b=Wk18T9rzce10Fum2UI6ADEgEPTAQf3A3S3DtLiWE8CxgAee6u3954rSnm0+nAflUeD
         dAu6nPNFHgO8rrISZhCyTlnkQewuDcA8RlHQDN2xWEmESxbI6WqlTW1DHcK8kLVuCoXb
         OlzeXwzUolHRWxorwHbG+KqJZFadxePlhXxvjzFThXyzCWrhVLpNfWlPWcio1ddPuCpf
         H5okjKhVGPeD1fAEZC5uCPS9iA+6OfymODuLCUfDOwAzhnks1h70N9ipl8Ct5/DkRLcA
         63ZNTJZVrlAtC9yPrIFpQCqjS6VpS47FItc9RCIuRcT+atPE1w+vzeOSbQcDNcnEuDTu
         Qh8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ALFooOBVP/Ot6LK9cIoK2rW/c29DtFbd6tZuzJyKCJKXKBGBo1PSrhzh/y/+ypONKf
         mFOZW22t5dOAHVQhk4ietTqVUQXWWEluNmkspRIdbt4AD2R1aSyNz6mLb3HXno34xJxe
         UfpPAiWfZ3sciLgJP//Bj+N2JJ8QsfHALwVEraYenNIS0ZGubsbXE4JI2uXePPufGOCf
         OFP8flq0ruIJp5PPq9r/i0QHxg7YycfGHKoAUj9gWE172RndIrGcUhnIgpx369ltIAlF
         tNsdgFMoZ1Hd03H7tx6iBEU4XvLT3Z/VMc2CYPR74+3pQi5EsW8/TVUF2p59lIrs+AA1
         K2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=T9PpeonV3jKjrXm+PGaVP2ZV8YCjzhs9Xkb3IZ3hwmOZOXpgl/b37N4WB0wMSoXj/T
         4zG58yszDdGeY3PU+0GFGGOrBSYSnwq1ABwDn60MSIG4BbOGLjVW5dyg9264HRs3DLRU
         nmQ9QEG/9xo5Oc6g3Z1i5tRo7Tkoo9emSKtL1Xm9SKHnxPlU+zn3tKrY7VkWOuEv+HGq
         Q54ZMo9gXjBXQxlEVpeG+MtTv8AgyatB3aaJTRhvjpXzTMxWT4oZfXfiyYfPGbag2GLn
         8ZAwnvddtstvpPrAleQviUjmraGJtWUM4UnHEX9ZTMGlk+oNFpwBVMLFvrHbEAwbHt1E
         uM7w==
X-Forwarded-Encrypted: i=1; AL+hErE30hQFkJQb7MdejJHmD8++OYGQp/nwxZ2ypAI5y89ohmTgjz7/D0LV/Hq3BsUHqCEKSi0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qhJk3o6em3OaJ0ntl43rsrwuTC6Lx2TnMlWAGySPB4hyAIfN1
	F7CXDJ1L9+63/HJJ65Mpv+zNjSgj01skI6HKybokVqloraB3NPiKsVkh9+iXsS3zO+4hR15DH5T
	TJl8fdqmhoGoBMBiRyWBr08tgAoJitl1a9yFobXnZ
X-Gm-Gg: AZFdTZfdjGoABZ6LiRMIABKzLDfOE0+wOTXPCMK25OsP2z8tx+1oRP1ZYsEy3gADk6w
	NaVmV6S85uOGTBdJggQUaKLKPVNCokVxno+nVjkyuwRHQafziR8e9PbCYA2IKEmd4vRmaqzEm94
	4JnqGIfbVVcktrsDv18jrwVONFVTx/UtjxiS46Eo+FpDttk8277W8t03BSuv62gr4PxsLFgMnMd
	wKw5DZeE3yH5hAuLeeGXG2nUvgflchj8PrUWKr99AYpDPBggM+6EUix9zZ552ukKAwOe+nvttqx
	pipkI0PzU5Xtgyffg7jpOH4JpvWhjpHKx5b3ku2oNvBl/qzvu/H1/KDIrjFQCeq0vIV+pq8sjZH
	BvGRWkimHgY/qzFUc7SperpGAsu/hXUsz6kZOtShRkR2z0GVBkksXHCCzQk22ybYCl5KcK+T270
	1xFuTHOIITnVIE9Eg6goaUOGxZrijXs9/yZsSwiYcdZbnyHu/603vieLRt4ry1142WVboshYJ7E
	zAbs6c9Ri0=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)
