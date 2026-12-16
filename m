Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440820;
	b=lK3FYadeM+W2w8o101Cl9QLKqbYVSGoZj0t2Pxy28gsSI2Wm3m51HmibRpsFiDPEVL12
	 ikHRt3m953Sfd5wLbAm8vQ8VMbWkhyZyinIfR5StbzAK/6IUKvt+1/KBt9k/gtq56SjhS
	 gQOaPuICAWAN20X+u81jWFBrr9ok6k+cWiQ/vjKzB1MukOzJHOttO55UQc4yVAaxVrYVf
	 BdvTGkylvsDlabVnQ8Z+oHbzFveo0dS0wuc7/7CEsmvFlgyfnGZgzc5ApCpstvjDn8eR2
	 rPzvFbAf2PiW6l/nVMX6lT9MAsbOGaP5LVrR13aDABsaK1opsqY1N2II17DrZRHW8TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
	b=E7HyrRQM0q4uwfEwitrfDiV3lqlD5NGmiYeItXWIjv9+I1y59K85k00QJwa8Nb8TFJhJ
	 Iyl5YZJ+rr5LaL5T6HVv6DvkHjtI/PESiPrGyNuFavUiRFxqCMwUvs/V0M9vp/lQzQltm
	 2ctYNtudB8+bBOuWWpHq3xLRegr5/9t0wIEYSTEnuKqsbVHOHFtrJSIIXlM/OQoXyKYH3
	 kRc26hFFKvKk0e98rpGJslQVM3TACc8bCOAImKe5vdV6JhtKTU6cRAp/WBYfDOcmzhEa3
	 cmM3bp6mo4M9OkFB/Yky0pROxcGsdGSTI1vHKqTNi6dfeCXI3EHqBIn+Si+4eWr5scg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nPNSnIlP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F7F606A326
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 17:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F7F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nPNSnIlP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso1793303f8f.1
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 09:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797440819; x=1798045619; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
        b=nPNSnIlP/IrY6N7x5vqc8L+s1X2dZSUmv3fVKpZrac8GcBIszpPNWa3JqQD5uwxReb
         P84tXs0zEnSs90FBZUEOtAnFWM4B02SlEqey2WFkFJXpy981zBthQwv9CwuHV8p/WP0C
         V4hjtNftPMboOlkPMEh8C49qzT6AS+w0hjw+A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440819; x=1798045619;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
        b=h8b0rmIf3cxOHYUlSjj3U87JMDKjnKPETzA7v9649FZPfKgBUPMJBkICrYPknj5pQB
         dJUuubOt1HLA7h+bkeJFOXslgKKagwMlkBtdsaYexmUMWILWEbwYLlb00qLilZbW5+HO
         ZjAHeI0iZFX4h7n11mreqDrBxl4B5iBQ0OYgIGotwUpqMDXn0/5u7FgxETM8gb63MRYn
         IjOgnZap7EDBurmdpBc8kwpnrHECT8NDFrfJeSPKzUBlACJH2qoYAZFs/e3lpDEaDHEM
         CPRcEjkak4j1FKD0ZnzojBIwwrCPafwdF9M7dWnxHezstkjiEREr6lq4XXIjV3b7Qwu9
         njJw==
X-Forwarded-Encrypted: i=1; AL+hErHStVI7E1iQQJwMC71vdgygdGRqIzp0JYMvB5eByq/UbzAMYVeWMlLdU8flVj+HvlX2UCQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaP4CorGZoLJOzlAwRY/hyPO8DQ0EQ+c4TqfqfGQ18DzWT7a9S
	v2eJ8E7JheOWqVMSUSCImCoX6cgQJoMXVcH8BirUfOj3MI6MIIGCZqrNF6EahWIOgQ==
X-Gm-Gg: AZFdTZdJ3koGFS78wUfYev26vc4lYMGEd+mzmI0nzkWTNqQ7/B1Eq9o/A3OyQMqx1tA
	UUYJ3/wKrziWAQhKMYctyPOGykaVKIxJAQjwa7pBPOrvTKqolE8cIOGrpHr5eeHjNv7h9bLCvb/
	PbYTn5UVQ7dzMIgjynmEWVmOv+1j/VjyoqWuu4juQ53mpX53VvI0EyOJf+AoHj5vUy90+ymdn4u
	uk1gjKSpG3tJr4kyamGdvGywNdmkM6XZ+avZ10CJ5j2g9akybIAd7dy2SlYYVYRFbzk0zROXBZl
	eq5s8mP56M4EnkzqeNFyyZBjmQ8tm6aeZN3CKFO6SkmWxO6InK9/TUJBUVcgF1IZFn0AZBji2lD
	FGFEn0AvFCh25ze+44u75tHaxvrNdNI+I6puPuLr5WTubZnCXf9EBa73oG5oxcbfZgPtUuxEink
	qbI5hhMTbnTwVDqPoeZeopJO7h1Hhq1U5oZBM7YqmZyJWUJM1e4Ztl8L5NwJnINutiqLIj6QrSs
	et3joQwNe1lo2th+JiAQwkGDS78OimFP6JLctiK+W6dEFB1m/zXh6jKr1ve+HSkEzmopMjdyp4K
	sV7C/NZFzLFy1VsOrv7JuoRDeqYxPoIVgwLVbZbqc5kWkB9gi4dUC9wOh7jaA3x4z+Swm54AUyQ
	iH49nUxa0TA==
X-Received: by 2002:a05:6000:18a6:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4ea7a8868b4mr6466542f8f.3.1797440818490;
        Wed, 16 Dec 2026 09:06:58 -0800 (PST)
Received: from google.com ([2a00:79e0:285b:8:43a5:5ff1:c524:df1c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm7175948f8f.10.2026.12.16.09.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:06:58 -0800 (PST)
Date: Wed, 16 Dec 2026 18:06:47 +0100
From: Dmytro Maluka <dmaluka@chromium.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Colton Lewis <coltonlewis@google.com>,
	Eric Auger <eauger@redhat.com>, Fuad Tabba <fuad.tabba@linux.dev>,
	Gautam Menghani <gautam@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>, Gokul K <gokul02k@gmail.com>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Hiroyuki Katsura <hk590@cam.ac.uk>,
	Itaru Kitayama <itaru.kitayama@fujitsu.com>,
	Jack Thomson <jackabt@amazon.com>, Jiaqi Yan <jiaqiyan@google.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jonathan Davies <jonathan.davies@nutanix.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Leonardo Bras <leo.bras@arm.com>, Like Xu <likexu@tencent.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Mark Brown <broonie@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Sean Christopherson <seanjc@google.com>,
	Sebastian Ene <sebastianene@google.com>,
	Sebastian Ott <sebott@redhat.com>,
	Shen Yongchao <grayhat@foxmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Stefan Teodorescu <fane@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Steven Price <steven.price@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>, Will Deacon <will@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org,
	Chuanxiao Dong <chuanxiao.dong@intel.com>,
	Grzegorz Jaszczyk <jaszczyk@chromium.org>,
	Vineeth Pillai <vineeth@bitbyteword.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
Message-ID: <ayLFJ7nnvZYeYCsR@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86pkxc1acv.wl-maz@kernel.org>

On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> On Wed, 14 Oct 2026 17:56:40 +0100,
> Paolo Bonzini <pbonzini@redhat.com> wrote:
> > 
> > On Wed, Oct 14, 2026 at 6:52 PM Marc Zyngier <maz@kernel.org> wrote:
> > >
> > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > Looks pretty good to me:
> > 
> > Good, applied (I idly wonder what the x86 maintainers would think of
> > KVM growing a memory allocator...).
> 
> If x86 ever grows something like pKVM, I have no doubt that this will
> be a requirement, just like the whole caretaker thingy will eventually
> grow into a full-blown hypervisor.
> 
> Bloat knows no boundary!

FWIW in our out-of-tree pKVM/x86 implementation we are not using an
allocator like this. We keep using the "legacy" method that arm64 used
to use, i.e. the host allocates contiguous page-aligned memory for
hypervisor's structures and donates them in-band in hypercalls. For x86
use cases (i.e. without TrustZone in the picture, etc) that seems to
work well enough so far.

And we couldn't really use this arm64's allocator as is. Dynamically
mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
can't just do, since on x86 (at least on Intel) flushing a remote CPU's
TLB requires sending an IPI to that CPU (or any other way to interrupt
it), while interrupts are disabled in the hypervisor.

So we have to avoid modifying any hyp stage-1 mappings at runtime (we
can remove and re-add mappings, but not change them), in particular to
avoid re-mapping a VA to a different PA. That might seem quite
restrictive, but, well, pKVM is supposed to be a small simple
specialized hypervisor.
