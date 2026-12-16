Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464684;
	b=e9dRZZRxW0mO9HBmkty3qtP0XXM2X9n8AZ508lQem2j0+K1xVp4AEk2JnuB5eOKbihHK
	 opyxFnJf+CEtqHcTQJC7aG9/aa1SBYVeY4kwIAYHQ98ST2Q5+Wp1u+SY701TobTXgVhZL
	 Ph0WWunDyvPIwRs76TbOMBi/FKzzspeVQww4nRHUtaMHuYInnR4iCj5w34BhhBpVpi4A7
	 jmoHVZm4Ssg2aJAM2TuDi8iFmnOoPJW70giBSV6ZEuXqmYtFWCJo1v85rYMZmsw4uQZeQ
	 ZySamZVa6bli70U0TfOqqO400XFApoPXMn2Dktugq5+tqsLX9BLkQPlpVydsCJ7iU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
	b=EuJImB6K5lXgDqZ4ExyGcI72jFzBHr5X79W7c4/twx/j4I+s7eUqfKHLDmN8u4cvXGgj
	 26JgeUojwkZgigyVJ4xHCfLPV0wH4t77Tjm5EKyk9AmbQ4gLnpEKlxzR5/qY64iTnXF6S
	 WO5KF9lzkllAmL+f9k/0T3YuRSgMk/iWaQFBFWLXv29GNfMMhdT2ElFN/bdvLnUt/PKgk
	 stohgVbVtE/zunVWNh+WIYFLHdjP8J63YfBqSv/Pf3HwGKWqwlkp1V4hofzCBuCQiWj/8
	 8+cagfatctKNYRsXQsR3DuUqRk3Y1xeA4aIlKgerETBrfIeU+UZyapv4doB9VTtfsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NaxJHNLY;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BE606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 23:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NaxJHNLY
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so123755a12.3
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 15:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797464682; x=1798069482; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
        b=NaxJHNLYHFI0avmSemwiRJV6pNxWviOfeicPTufb/R+Xk1ovg/++vy5ShBqgSTc1Yq
         M6a2ud0L0ZFFTLPvxQMQRN78W2+jQi2ipOZ3u+PimJ/m45LRz4Ara1obj5NBv3zPirOj
         prseFjUC7Z1I0kYsNNcKw36Z7Q/pbCXgX1VrU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464682; x=1798069482;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
        b=hRxKkPd1PYZkacGr2rLNjpQZfMQsVQ4Tw51JZP8Z2UBUAUrg50t6Vp7a7j3UhhmjLU
         8V8Jbrj0d4OSWKUttF8mmqaPcJtGeJK8Nfv8TugmLV5/S5JWdu0D0y7owobjuA80zhCT
         nHZx+Bdn3OQ5mHIg6GA1wFHyJRfs7QKWD7v9XnZbVMj4q/lGKmAO96W/3X8gJAZG33Ga
         ky2LWjmGgUdNYAYuVkq/DJUjtEzECf2GQj7JqjcVRcYWJjXo57WpGB7mHGCgcOZUCW88
         E6XxMKtA970UwmTBYHk6d9EB9NlcJmYUaekgTX5wzQ87Jn7h+qIq+Q/NLvsPTb+ahK27
         L3dQ==
X-Forwarded-Encrypted: i=1; AL+hErHapFhzeFbJc9P4UrIJViguYolHiK0XewTV5ko9KBL9tyXalqM0N7y8r9j2hD8FlxV+ZxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc3YzQI8HzE3mTfDch/9pswM1VtP1dmun8X9wiaOxT+rp+QZU9
	nRK3phA2OsX0I/rW2xJIcgJp6U25nTxFXqiJMaGRvwBquT4A9A3Nr+IwSIJs2aWBxQ==
X-Gm-Gg: AZFdTZdD4/bu/beYVuRikvlAfML4OKky/E+FtTE/Zi6/w/0nc8QbrDhGWM8hfb5LHkd
	alsdB0UudE8t7wqHF5OFgX4kyBdWErCHFZ185iOqgrPgmUvkiGG1mf66JHJdvm/TjBICHr3NKPl
	fHg/JaXvGbdACsxVpUntF08wqu5GA2jHkkzJ3U80c8vgBLc1Ow1K2KymVo9O0yYRasP5HhNYmzT
	8YmFwUzimixBuQySfso05co6ViQPztgqWaxffjS8upSJ4xMrPCpFnDPc+E5gYK9DWdU+3CqY/tU
	Iim6hEQtnVGQd1/rdt6ErcAQ7RPdsNr/GcL44ERuMVGuhGjHS9/nY3aiMWYNNVr7L7qHs9V3Dgw
	MLWfekyiB6FWLxytx8hh+OSJqPYfMTmk1zW1ZObPHVnGKktlqk/vW/osNbtAy6KS6yWUgK/TKKk
	Kc8kf9wp52PIrRTcjJFfSJbR1j8kQqW4/mbt5fABdHzHfwXY4ltEQgBUBMSYWdB5FVW45Im/UvB
	wmnA/4lPr9lVQ0aafhgfZtXiikZdIw0JzOQtY7v/Z1WfkbIi1V2qCb2qPy0f0fBd8a94RiYfFOe
	W8Jz/4rRYZasA95by98xo09w1IlIMZlMJzb/99ZrXr/OeJX8tfMzfA==
X-Received: by 2002:a05:6402:1d52:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6cb36041a34mr77159a12.45.1797464681958;
        Wed, 16 Dec 2026 15:44:41 -0800 (PST)
Received: from google.com ([2a02:a31b:20c3:6680:26a4:8dac:ba67:489e])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2232097a12.17.2026.12.16.15.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:44:40 -0800 (PST)
Date: Thu, 17 Dec 2026 00:44:30 +0100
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
Message-ID: <ayMiXmS0ZSW2f4zp@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
 <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org>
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
In-Reply-To: <874iccoq1m.wl-maz@kernel.org>

On Wed, Dec 16, 2026 at 09:48:21PM +0000, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 17:06:47 +0000,
> Dmytro Maluka <dmaluka@chromium.org> wrote:
> > 
> > On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> > > On Wed, 14 Oct 2026 17:56:40 +0100,
> > > Paolo Bonzini <pbonzini@redhat.com> wrote:
> > > > 
> > > > On Wed, Oct 14, 2026 at 6:52 PM Marc Zyngier <maz@kernel.org> wrote:
> > > > >
> > > > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > > > Looks pretty good to me:
> > > > 
> > > > Good, applied (I idly wonder what the x86 maintainers would think of
> > > > KVM growing a memory allocator...).
> > > 
> > > If x86 ever grows something like pKVM, I have no doubt that this will
> > > be a requirement, just like the whole caretaker thingy will eventually
> > > grow into a full-blown hypervisor.
> > > 
> > > Bloat knows no boundary!
> > 
> > FWIW in our out-of-tree pKVM/x86 implementation we are not using an
> > allocator like this. We keep using the "legacy" method that arm64 used
> > to use, i.e. the host allocates contiguous page-aligned memory for
> > hypervisor's structures and donates them in-band in hypercalls. For x86
> > use cases (i.e. without TrustZone in the picture, etc) that seems to
> > work well enough so far.
> 
> If you don't need it, that's absolutely fine. pKVM/arm64 has the need,
> and what it needs it gets. It is that simple.

Sure, I don't question its usefulness.

It would be actually nice if we could reuse this allocator on x86 (its
implementation looks largely arch-agnostic anyway), if not the
unfortunate x86 HW limitation I mentioned.

> > And we couldn't really use this arm64's allocator as is. Dynamically
> > mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
> > TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
> > can't just do, since on x86 (at least on Intel) flushing a remote CPU's
> > TLB requires sending an IPI to that CPU (or any other way to interrupt
> > it), while interrupts are disabled in the hypervisor.
> 
> Sorry, but I can't bring myself to care about lesser architectures ;-)
> 
> > 
> > So we have to avoid modifying any hyp stage-1 mappings at runtime (we
> > can remove and re-add mappings, but not change them), in particular to
> > avoid re-mapping a VA to a different PA. That might seem quite
> > restrictive, but, well, pKVM is supposed to be a small simple
> > specialized hypervisor.
> 
> No. pKVM is supposed to be a *useful* hypervisor, and not a limited
> toy. It is expected to be strictly equivalent to the "full fat" KVM,
> only with added CoCo guarantees. Every aspect of it that is not in
> line with KVM is a bug that will eventually have to be fixed.

Sure, by "pKVM" here I meant the small trusted hypervisor responsible
for the CoCo guarantees (i.e. the EL2 part in the arm64 case), not the
whole KVM/pKVM stack. A standalone sub-page allocator inside this
hypervisor (as opposed to relying on host-side page-granular
allocations) is not a prerequisite for functional equivalence to regular
KVM, it is just an efficiency thing, correct?
